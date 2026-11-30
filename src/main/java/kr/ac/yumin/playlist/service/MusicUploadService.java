package kr.ac.yumin.playlist.service;

import kr.ac.yumin.playlist.config.Database;
import kr.ac.yumin.playlist.dao.Jdbc;
import kr.ac.yumin.playlist.model.Member;

import java.nio.file.*;
import java.time.*;
import java.time.format.DateTimeParseException;
import java.util.*;

import javax.sound.sampled.AudioSystem;

/** Registers private local music and all required metadata in one Oracle transaction. */
public final class MusicUploadService {
    public record Draft(
            String title,
            String artist,
            String album,
            String albumType,
            String genre,
            String releaseDate,
            String description,
            String lyricist,
            String composer,
            String arranger) {}

    private final Member member;

    public MusicUploadService(Member member) {
        this.member = Objects.requireNonNull(member);
    }

    public static Draft validate(Draft d) {
        if (d == null) throw new AppException("곡 정보를 입력해 주세요.");
        String date = AuthService.text(d.releaseDate(), "발매일", 10, true);
        try {
            if (!date.matches("[0-9]{4}-[0-9]{2}-[0-9]{2}"))
                throw new DateTimeParseException("format", date, 0);
            LocalDate.parse(date);
        } catch (DateTimeParseException e) {
            throw new AppException("발매일은 실제 날짜를 YYYY-MM-DD 형식으로 입력해 주세요.");
        }
        return new Draft(
                AuthService.text(d.title(), "제목", 200, true),
                AuthService.text(d.artist(), "아티스트", 120, true),
                AuthService.text(d.album(), "앨범명", 200, true),
                AuthService.text(d.albumType(), "앨범 유형", 80, true),
                AuthService.text(d.genre(), "장르", 80, true),
                date,
                AuthService.text(d.description(), "곡 설명", 2000, true),
                AuthService.text(d.lyricist(), "작사", 200, true),
                AuthService.text(d.composer(), "작곡", 200, true),
                AuthService.text(d.arranger(), "편곡", 200, true));
    }

    public long upload(Draft input, Path source) throws Exception {
        Draft d = validate(input);
        if (source == null
                || !Files.isRegularFile(source)
                || !source.getFileName().toString().toLowerCase(Locale.ROOT).endsWith(".mp3")
                || Files.size(source) == 0
                || Files.size(source) > 100_000_000)
            throw new AppException("재생 가능한 100MB 이하의 MP3 파일을 선택해 주세요.");
        Path folder = Path.of("config/audio");
        Files.createDirectories(folder);
        String name = UUID.randomUUID() + ".mp3";
        Path target = folder.resolve(name);
        boolean committed = false, owned = false;
        try {
            Files.createFile(target);
            owned = true;
            Files.copy(source, target, StandardCopyOption.REPLACE_EXISTING);
            int seconds;
            try {
                if (Files.size(target) > 100_000_000
                        || !"mp3"
                                .equalsIgnoreCase(
                                        AudioSystem.getAudioFileFormat(target.toFile())
                                                .getType()
                                                .getExtension()))
                    throw new AppException("MP3 형식 확인 실패");
                seconds = LocalAudioService.duration(target);
            } catch (Exception e) {
                throw new AppException("재생 가능한 MP3 파일이 아닙니다. 파일을 다시 선택해 주세요.");
            }
            if (seconds <= 0) throw new AppException("재생 길이를 확인할 수 없는 음원입니다.");
            try (var c = Database.open()) {
                c.setAutoCommit(false);
                try {
                    long song = Jdbc.number(c, "SELECT SEQ_UPLOAD_SONG.NEXTVAL FROM DUAL"),
                            artist = Jdbc.number(c, "SELECT SEQ_UPLOAD_ARTIST.NEXTVAL FROM DUAL"),
                            album = Jdbc.number(c, "SELECT SEQ_UPLOAD_ALBUM.NEXTVAL FROM DUAL");
                    var date = java.sql.Date.valueOf(d.releaseDate());
                    Jdbc.update(
                            c,
                            "INSERT INTO ARTIST(artist_id,artist_name,country) VALUES(?,?,'미확인')",
                            artist,
                            d.artist());
                    Jdbc.update(
                            c,
                            "INSERT INTO"
                                + " SONG(song_id,title,album_title,genre,release_date,duration_seconds,description,uploaded_by)"
                                + " VALUES(?,?,?,?,?,?,?,?)",
                            song,
                            d.title(),
                            d.album(),
                            d.genre(),
                            date,
                            seconds,
                            d.description(),
                            member.id());
                    Jdbc.update(
                            c,
                            "INSERT INTO SONG_ARTIST(song_id,artist_id) VALUES(?,?)",
                            song,
                            artist);
                    Jdbc.update(
                            c,
                            "INSERT INTO"
                                + " SONG_MEDIA(song_id,resource_path,performer,source_url,license_name)"
                                + " VALUES(?,?,?,'local:private','사용자 업로드 음원')",
                            song,
                            "local-audio/" + name,
                            d.artist());
                    Jdbc.update(
                            c,
                            "INSERT INTO MUSIC_CATALOG(song_id,melon_song_id,is_active)"
                                + " VALUES(?,NULL,'Y')",
                            song);
                    Jdbc.update(
                            c,
                            "INSERT INTO"
                                + " ALBUM_INFO(album_id,album_title,album_artists,release_date,album_type,genre,source_url)"
                                + " VALUES(?,?,?,?,?,?,'local:upload')",
                            album,
                            d.album(),
                            d.artist(),
                            date,
                            d.albumType(),
                            d.genre());
                    Jdbc.update(
                            c,
                            "INSERT INTO SONG_DETAIL(song_id,album_id,source_url)"
                                + " VALUES(?,?,'local:upload')",
                            song,
                            album);
                    String[] roles = {"작사", "작곡", "편곡"},
                            people = {d.lyricist(), d.composer(), d.arranger()};
                    for (int i = 0; i < roles.length; i++)
                        Jdbc.update(
                                c,
                                "INSERT INTO"
                                    + " SONG_CREDIT(song_id,credit_role,credit_order,person_name)"
                                    + " VALUES(?,?,1,?)",
                                song,
                                roles[i],
                                people[i]);
                    c.commit();
                    committed = true;
                    return song;
                } catch (Exception e) {
                    c.rollback();
                    throw e;
                }
            }
        } finally {
            if (owned && !committed) Files.deleteIfExists(target);
        }
    }
}
