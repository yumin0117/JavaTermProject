package kr.ac.yumin.playlist;

import static org.junit.jupiter.api.Assertions.*;

import com.google.gson.*;

import kr.ac.yumin.playlist.config.Database;
import kr.ac.yumin.playlist.dao.Jdbc;
import kr.ac.yumin.playlist.web.WebServer;

import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;

import java.io.*;
import java.net.*;
import java.net.http.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;

import javax.sound.sampled.AudioSystem;

@Tag("oracle")
class WebOracleTest {
    @TempDir Path folder;
    private final Gson gson = new Gson();

    private class Browser {
        final URI base;
        final HttpClient client =
                HttpClient.newBuilder()
                        .cookieHandler(new CookieManager(null, CookiePolicy.ACCEPT_ALL))
                        .build();
        String token;

        Browser(URI base) throws Exception {
            this.base = base;
            token = get("api/state").get("csrfToken").getAsString();
        }

        HttpResponse<byte[]> request(String path, Object body) throws Exception {
            var request = HttpRequest.newBuilder(base.resolve(path));
            if (body == null) request.GET();
            else
                request.header("Content-Type", "application/json")
                        .header("X-Muse-Token", token)
                        .POST(
                                HttpRequest.BodyPublishers.ofString(
                                        gson.toJson(body), StandardCharsets.UTF_8));
            return client.send(request.build(), HttpResponse.BodyHandlers.ofByteArray());
        }

        JsonObject get(String path) throws Exception {
            return object(request(path, null));
        }

        JsonObject post(String path, Object body) throws Exception {
            return object(request(path, body));
        }

        JsonObject object(HttpResponse<byte[]> response) {
            String body = new String(response.body(), StandardCharsets.UTF_8);
            assertEquals(200, response.statusCode(), body);
            return JsonParser.parseString(body).getAsJsonObject();
        }
    }

    private void cleanup() throws Exception {
        Path profiles = folder.resolve("profiles");
        if (!Files.exists(profiles)) return;
        try (var files = Files.list(profiles);
                var c = Database.open()) {
            for (Path file : files.filter(p -> p.toString().endsWith(".properties")).toList()) {
                Properties p = new Properties();
                try (var reader = Files.newBufferedReader(file, StandardCharsets.UTF_8)) {
                    p.load(reader);
                }
                String id = p.getProperty("member.id");
                Jdbc.update(c, "DELETE FROM PLAYLIST_LIKE WHERE member_id=?", id);
                Jdbc.update(c, "DELETE FROM PLAYLIST WHERE member_id=?", id);
                Jdbc.update(c, "DELETE FROM SONG_FAVORITE WHERE member_id=?", id);
                Jdbc.update(c, "DELETE FROM MEMBERSHIP_ORDER WHERE member_id=?", id);
                var songs =
                        Jdbc.list(
                                c,
                                "SELECT song_id FROM SONG WHERE uploaded_by=?",
                                r -> r.getLong(1),
                                id);
                for (long song : songs) {
                    long album =
                            Jdbc.number(
                                    c, "SELECT album_id FROM SONG_DETAIL WHERE song_id=?", song);
                    long artist =
                            Jdbc.number(
                                    c, "SELECT artist_id FROM SONG_ARTIST WHERE song_id=?", song);
                    String resource =
                            Jdbc.list(
                                            c,
                                            "SELECT resource_path FROM SONG_MEDIA WHERE song_id=?",
                                            r -> r.getString(1),
                                            song)
                                    .get(0);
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
                    String name = resource.substring("local-audio/".length());
                    Files.deleteIfExists(Path.of("config/audio", name));
                    Path preview = Path.of(".runtime/web-preview");
                    if (Files.exists(preview))
                        try (var paths = Files.list(preview)) {
                            for (Path cached :
                                    paths.filter(
                                                    f ->
                                                            f.getFileName()
                                                                    .toString()
                                                                    .startsWith(name + "-"))
                                            .toList()) Files.deleteIfExists(cached);
                        }
                }
                Jdbc.update(c, "DELETE FROM MEMBER WHERE member_id=?", id);
            }
        }
    }

    @Test
    void browserCookiesSeparateOracleCrudFavoritesAndMockPayments() throws Exception {
        try (var server = new WebServer(null, 0, folder.resolve("profiles"))) {
            server.start();
            var a = new Browser(server.uri());
            var b = new Browser(server.uri());
            var state = a.get("api/state");
            assertEquals(150, state.getAsJsonArray("tracks").size());
            long song =
                    state.getAsJsonArray("tracks").get(0).getAsJsonObject().get("id").getAsLong();
            long second =
                    state.getAsJsonArray("tracks").get(1).getAsJsonObject().get("id").getAsLong();
            var created =
                    a.post(
                            "api/playlist",
                            Map.of(
                                    "action",
                                    "create",
                                    "title",
                                    "WEB_CRUD_PRIVATE",
                                    "description",
                                    "검증",
                                    "isPublic",
                                    false));
            long id = created.get("id").getAsLong();
            assertEquals(0, b.get("api/state").getAsJsonArray("playlists").size());
            assertNotEquals(200, b.request("api/playlist?id=" + id, null).statusCode());
            assertEquals(
                    400,
                    b.request(
                                    "api/playlist",
                                    Map.of("action", "edit", "id", id, "title", "forbidden"))
                            .statusCode());
            a.post(
                    "api/playlist",
                    Map.of(
                            "action",
                            "edit",
                            "id",
                            id,
                            "title",
                            "WEB_CRUD_UPDATED",
                            "description",
                            "수정",
                            "isPublic",
                            true));
            for (long s : List.of(song, second))
                a.post("api/playlist", Map.of("action", "add", "id", id, "songId", s));
            a.post(
                    "api/playlist",
                    Map.of("action", "move", "id", id, "songId", second, "direction", -1));
            assertEquals(
                    second,
                    a.get("api/playlist?id=" + id)
                            .getAsJsonArray("songs")
                            .get(0)
                            .getAsJsonObject()
                            .get("id")
                            .getAsLong());
            a.post("api/favorite", Map.of("id", song, "value", true));
            assertEquals(1, a.get("api/state").getAsJsonArray("favorites").size());
            assertEquals(0, b.get("api/state").getAsJsonArray("favorites").size());
            String request = UUID.randomUUID().toString();
            a.post("api/membership", Map.of("action", "purchase", "requestId", request));
            a.post("api/membership", Map.of("action", "purchase", "requestId", request));
            assertTrue(a.get("api/pass").get("active").getAsBoolean());
            assertFalse(b.get("api/pass").get("active").getAsBoolean());
            a.post("api/membership", Map.of("action", "cancel"));
            assertFalse(a.get("api/pass").get("active").getAsBoolean());
            a.post("api/playlist", Map.of("action", "remove", "id", id, "songId", song));
            assertEquals(1, a.get("api/playlist?id=" + id).getAsJsonArray("songs").size());
            a.post("api/playlist", Map.of("action", "delete", "id", id));
            assertEquals(0, a.get("api/state").getAsJsonArray("playlists").size());
            assertTrue(a.get("api/album?id=" + song).has("credits"));
            assertTrue(a.get("api/play?id=" + song).has("video"));
        } finally {
            cleanup();
        }
    }

    @Test
    void uploadRequiresMetadataAndServesOnlyAuthorizedPreviewOrPaidAudioRanges() throws Exception {
        try (var server = new WebServer(null, 0, folder.resolve("profiles"))) {
            server.start();
            var a = new Browser(server.uri());
            var b = new Browser(server.uri());
            byte[] mp3;
            try (var in = getClass().getResourceAsStream("/audio/minute-waltz.mp3")) {
                mp3 = in.readAllBytes();
            }
            var draft =
                    Map.of(
                            "title",
                            "WEB_PRIVATE_UPLOAD",
                            "artist",
                            "웹 검증",
                            "album",
                            "웹 검증 앨범",
                            "albumType",
                            "싱글",
                            "genre",
                            "기악",
                            "releaseDate",
                            "2026-11-30",
                            "description",
                            "웹 업로드 검증",
                            "lyricist",
                            "해당 없음",
                            "composer",
                            "검증",
                            "arranger",
                            "해당 없음");
            var invalid =
                    HttpRequest.newBuilder(server.uri().resolve("api/upload"))
                            .header("X-Muse-Token", a.token)
                            .header(
                                    "X-Muse-Metadata",
                                    Base64.getEncoder().encodeToString("{}".getBytes()))
                            .POST(HttpRequest.BodyPublishers.ofByteArray(mp3))
                            .build();
            assertEquals(
                    400, a.client.send(invalid, HttpResponse.BodyHandlers.ofString()).statusCode());
            var upload =
                    HttpRequest.newBuilder(server.uri().resolve("api/upload"))
                            .header("X-Muse-Token", a.token)
                            .header(
                                    "X-Muse-Metadata",
                                    Base64.getEncoder()
                                            .encodeToString(
                                                    gson.toJson(draft)
                                                            .getBytes(StandardCharsets.UTF_8)))
                            .POST(HttpRequest.BodyPublishers.ofByteArray(mp3))
                            .build();
            long id =
                    a.object(a.client.send(upload, HttpResponse.BodyHandlers.ofByteArray()))
                            .get("id")
                            .getAsLong();
            assertEquals(151, a.get("api/state").getAsJsonArray("tracks").size());
            assertEquals(150, b.get("api/state").getAsJsonArray("tracks").size());
            assertEquals(404, b.request("api/play?id=" + id, null).statusCode());
            var preview = a.request("api/audio?id=" + id, null);
            assertEquals(200, preview.statusCode());
            assertTrue(
                    preview.headers().firstValue("Content-Type").orElse("").contains("audio/wav"));
            try (var wav =
                    AudioSystem.getAudioInputStream(new ByteArrayInputStream(preview.body()))) {
                double seconds = wav.getFrameLength() / wav.getFormat().getFrameRate();
                assertEquals(60, seconds, .01);
            }
            a.post(
                    "api/membership",
                    Map.of("action", "purchase", "requestId", UUID.randomUUID().toString()));
            var range =
                    HttpRequest.newBuilder(server.uri().resolve("api/audio?id=" + id))
                            .header("Range", "bytes=0-63")
                            .GET()
                            .build();
            var paid = a.client.send(range, HttpResponse.BodyHandlers.ofByteArray());
            assertEquals(206, paid.statusCode());
            assertEquals(64, paid.body().length);
            assertTrue(paid.headers().firstValue("Content-Type").orElse("").contains("audio/mpeg"));
            var badRange =
                    HttpRequest.newBuilder(server.uri().resolve("api/audio?id=" + id))
                            .header("Range", "bytes=9999999999-")
                            .GET()
                            .build();
            assertEquals(
                    416,
                    a.client.send(badRange, HttpResponse.BodyHandlers.ofByteArray()).statusCode());
            a.post("api/membership", Map.of("action", "cancel"));
            assertTrue(
                    a.request("api/audio?id=" + id, null)
                            .headers()
                            .firstValue("Content-Type")
                            .orElse("")
                            .contains("audio/wav"));
        } finally {
            cleanup();
        }
    }
}
