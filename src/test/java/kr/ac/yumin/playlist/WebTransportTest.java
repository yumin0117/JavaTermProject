package kr.ac.yumin.playlist;

import static org.junit.jupiter.api.Assertions.*;

import kr.ac.yumin.playlist.model.Member;
import kr.ac.yumin.playlist.web.WebServer;

import org.junit.jupiter.api.Test;

import java.net.http.*;

class WebTransportTest {
    @Test
    void servesOnlyWebAssetsAndRejectsUntrustedMutationsWithoutTouchingDatabase() throws Exception {
        try (var server = new WebServer(new Member("web-test", "검증", "web@test.invalid"), 0)) {
            server.start();
            var client = HttpClient.newHttpClient();
            var page =
                    client.send(
                            HttpRequest.newBuilder(server.uri()).GET().build(),
                            HttpResponse.BodyHandlers.ofString());
            assertEquals(200, page.statusCode());
            assertTrue(page.body().contains("음악 업로드"));
            assertTrue(
                    page.headers()
                            .firstValue("Content-Security-Policy")
                            .orElse("")
                            .contains("frame-ancestors 'none'"));
            assertEquals(
                    404,
                    client.send(
                                    HttpRequest.newBuilder(
                                                    server.uri().resolve("config/db.properties"))
                                            .GET()
                                            .build(),
                                    HttpResponse.BodyHandlers.ofString())
                            .statusCode());
            var noToken =
                    HttpRequest.newBuilder(server.uri().resolve("api/playlist"))
                            .POST(HttpRequest.BodyPublishers.ofString("{}"))
                            .build();
            assertEquals(
                    403, client.send(noToken, HttpResponse.BodyHandlers.ofString()).statusCode());
            var foreign =
                    HttpRequest.newBuilder(server.uri().resolve("api/playlist"))
                            .header("Origin", "https://untrusted.invalid")
                            .header("X-Muse-Token", "invalid")
                            .POST(HttpRequest.BodyPublishers.ofString("{}"))
                            .build();
            assertEquals(
                    403, client.send(foreign, HttpResponse.BodyHandlers.ofString()).statusCode());
            var js =
                    client.send(
                            HttpRequest.newBuilder(server.uri().resolve("app.js")).GET().build(),
                            HttpResponse.BodyHandlers.ofString());
            assertEquals(200, js.statusCode());
            assertTrue(
                    js.headers().firstValue("Content-Type").orElse("").contains("text/javascript"));
        }
    }
}
