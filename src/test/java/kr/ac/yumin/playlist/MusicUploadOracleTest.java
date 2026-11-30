package kr.ac.yumin.playlist;

import static org.junit.jupiter.api.Assertions.*;

import kr.ac.yumin.playlist.config.Database;
import kr.ac.yumin.playlist.dao.*;
import kr.ac.yumin.playlist.model.Member;
import kr.ac.yumin.playlist.service.*;

import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;

import java.nio.file.*;
import java.time.LocalDate;
import java.util.*;

@Tag("oracle")
class MusicUploadOracleTest {
    @TempDir Path folder;

    private MusicUploadService.Draft draft() {
        return new MusicUploadService.Draft(
                "UPLOAD_PRIVATE_TITLE_SENTINEL",
                "UPLOAD_PRIVATE_ARTIST_SENTINEL",
                "개인 업로드 검증 앨범",
                "싱글",
                "기악",
                "2026-11-30",
                "UPLOAD_PRIVATE_DESCRIPTION_SENTINEL",
                "해당 없음",
                "작곡 검증",
                "편곡 검증");
    }

    private Path mp3() throws Exception {
        Path p = folder.resolve("upload-test.mp3");
        try (var in = getClass().getResourceAsStream("/audio/minute-waltz.mp3")) {
            Files.copy(in, p);
        }
        return p;
    }

    private Set<String> files() throws Exception {
        Path dir = Path.of("config/audio");
        if (!Files.exists(dir)) return Set.of();
        try (var stream = Files.list(dir)) {
            return stream.map(p -> p.getFileName().toString())
                    .collect(java.util.stream.Collectors.toSet());
        }
    }

    @Test
    void uploadPersistsMetadataAndIsPrivatePlayableAndUsableInPlaylists() throws Exception {
        var owner = new LocalProfileService().resolve(folder.resolve("owner.properties"));
        var other = new LocalProfileService().resolve(folder.resolve("other.properties"));
        long song = 0, album = 0, artist = 0, playlist = 0;
        Path copied = null;
        var lists = new PlaylistService(owner);
        int publicCount;
        try (var c = Database.open()) {
            publicCount = new MediaDao().catalog(c).size();
        }
        try {
            song = new MusicUploadService(owner).upload(draft(), mp3());
            final long id = song;
            var local = new MusicLibraryService(owner).authorize(id);
            copied = Path.of("config/audio", local.track().resource().substring(12));
            assertEquals(108, local.track().song().seconds());
            assertTrue(Files.isRegularFile(copied));
            assertEquals(60, local.pass().limitSeconds(108));
            assertTrue(
                    new MusicLibraryService(owner)
                            .catalog().stream().anyMatch(t -> t.song().id() == id));
            assertFalse(
                    new MusicLibraryService(other)
                            .catalog().stream().anyMatch(t -> t.song().id() == id));
            assertThrows(AppException.class, () -> new MusicLibraryService(other).authorize(id));
            assertEquals(1, lists.searchPlayable(draft().title()).size());
            assertTrue(new PlaylistService(other).searchPlayable(draft().title()).isEmpty());
            var detail = new AlbumService().load(id, true);
            album = detail.albumId();
            assertEquals(draft().description(), detail.description());
            assertEquals(LocalDate.of(2026, 11, 30), detail.releaseDate());
            assertEquals(draft().composer(), detail.people("작곡"));
            assertEquals(3, detail.credits().size());
            playlist = lists.create("업로드 목록 검증", "", false);
            lists.add(playlist, id);
            assertEquals(id, lists.detail(playlist).songs().get(0).id());
            new FavoriteService(owner).set(id, true);
            try (var c = Database.open()) {
                artist = Jdbc.number(c, "SELECT artist_id FROM SONG_ARTIST WHERE song_id=?", id);
                assertEquals(publicCount, new MediaDao().catalog(c).size());
            }
            // Exercise the actual public-data exporter while a private upload exists.
            Path snapshot = folder.resolve("public.sql");
            var process =
                    new ProcessBuilder(
                                    Path.of(System.getProperty("java.home"), "bin/java.exe")
                                            .toString(),
                                    "-Dfile.encoding=UTF-8",
                                    "-cp",
                                    System.getProperty("java.class.path"),
                                    "tools/ExportLibrary.java",
                                    snapshot.toString())
                            .redirectErrorStream(true)
                            .start();
            String output =
                    new String(
                            process.getInputStream().readAllBytes(),
                            java.nio.charset.StandardCharsets.UTF_8);
            assertEquals(0, process.waitFor(), output);
            String sql = Files.readString(snapshot);
            assertFalse(sql.contains("UPLOAD_PRIVATE_"));
            assertFalse(sql.contains(owner.id()));
            assertFalse(sql.contains(Long.toString(id)));
            assertFalse(sql.contains(Long.toString(album)));
            assertFalse(sql.contains(Long.toString(artist)));
        } finally {
            if (playlist != 0) lists.delete(playlist);
            try (var c = Database.open()) {
                if (song != 0) {
                    if (artist == 0)
                        artist =
                                Jdbc.number(
                                        c,
                                        "SELECT artist_id FROM SONG_ARTIST WHERE song_id=?",
                                        song);
                    if (album == 0)
                        album =
                                Jdbc.number(
                                        c,
                                        "SELECT album_id FROM SONG_DETAIL WHERE song_id=?",
                                        song);
                    for (String table :
                            List.of(
                                    "SONG_FAVORITE",
                                    "SONG_CREDIT",
                                    "SONG_DETAIL",
                                    "MUSIC_CATALOG",
                                    "SONG_MEDIA",
                                    "SONG_ARTIST"))
                        Jdbc.update(c, "DELETE FROM " + table + " WHERE song_id=?", song);
                    Jdbc.update(c, "DELETE FROM SONG WHERE song_id=?", song);
                    Jdbc.update(c, "DELETE FROM ALBUM_INFO WHERE album_id=?", album);
                    Jdbc.update(c, "DELETE FROM ARTIST WHERE artist_id=?", artist);
                }
                Jdbc.update(
                        c, "DELETE FROM MEMBER WHERE member_id IN(?,?)", owner.id(), other.id());
            }
            if (copied != null) Files.deleteIfExists(copied);
        }
    }

    @Test
    void badFilesAndDatabaseFailureLeaveNoPartialSongsOrCopiedFiles() throws Exception {
        var service =
                new MusicUploadService(
                        new Member("missing-upload-user", "검증", "missing@example.invalid"));
        Set<String> before = files();
        long songs, artists, albums;
        try (var c = Database.open()) {
            songs = Jdbc.number(c, "SELECT COUNT(*) FROM SONG");
            artists = Jdbc.number(c, "SELECT COUNT(*) FROM ARTIST");
            albums = Jdbc.number(c, "SELECT COUNT(*) FROM ALBUM_INFO");
        }
        assertThrows(AppException.class, () -> service.upload(draft(), null));
        Path fake = folder.resolve("broken.mp3");
        Files.writeString(fake, "This is not an MP3 recording");
        assertThrows(AppException.class, () -> service.upload(draft(), fake));
        assertEquals(before, files());
        Path valid = mp3();
        assertThrows(java.sql.SQLException.class, () -> service.upload(draft(), valid));
        assertEquals(before, files());
        try (var c = Database.open()) {
            assertEquals(songs, Jdbc.number(c, "SELECT COUNT(*) FROM SONG"));
            assertEquals(artists, Jdbc.number(c, "SELECT COUNT(*) FROM ARTIST"));
            assertEquals(albums, Jdbc.number(c, "SELECT COUNT(*) FROM ALBUM_INFO"));
        }
    }
}
