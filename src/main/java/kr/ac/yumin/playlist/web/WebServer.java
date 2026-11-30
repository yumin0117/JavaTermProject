package kr.ac.yumin.playlist.web;

import com.google.gson.*;
import com.sun.net.httpserver.*;

import kr.ac.yumin.playlist.model.*;
import kr.ac.yumin.playlist.service.*;

import java.io.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.security.SecureRandom;
import java.time.*;
import java.util.*;
import java.util.concurrent.*;

import javax.sound.sampled.*;

public final class WebServer implements AutoCloseable {
    private final HttpServer server;
    private final ExecutorService workers = Executors.newFixedThreadPool(8);

    private record User(
            Member member,
            String token,
            MusicLibraryService library,
            PlaylistService playlists,
            MembershipService membership,
            FavoriteService favorites) {
        User(Member member, String token) {
            this(
                    member,
                    token,
                    new MusicLibraryService(member),
                    new PlaylistService(member),
                    new MembershipService(member),
                    new FavoriteService(member));
        }
    }

    private final User defaultUser;
    private final Map<String, User> users = new ConcurrentHashMap<>();
    private final OnlineVideoService videos = new OnlineVideoService();
    private final String gatewaySecret, publicOrigin;
    private final Path profilesDir;
    private final Gson json =
            new GsonBuilder()
                    .registerTypeAdapter(
                            LocalDate.class,
                            (JsonSerializer<LocalDate>)
                                    (v, t, c) -> new JsonPrimitive(v.toString()))
                    .registerTypeAdapter(
                            LocalDateTime.class,
                            (JsonSerializer<LocalDateTime>)
                                    (v, t, c) -> new JsonPrimitive(v.toString()))
                    .create();

    public WebServer(Member member, int port) throws IOException {
        this(member, port, Path.of("config/web-profiles"));
    }

    public WebServer(Member member, int port, Path profiles) throws IOException {
        profilesDir = profiles;
        defaultUser = member == null ? null : new User(member, nonce());
        Properties settings = new Properties();
        Path gateway = Path.of("config/web-gateway.properties");
        if (Files.exists(gateway))
            try (Reader in = Files.newBufferedReader(gateway, StandardCharsets.UTF_8)) {
                settings.load(in);
            }
        gatewaySecret = settings.getProperty("gateway.secret", "");
        publicOrigin = settings.getProperty("public.origin", "");
        server = HttpServer.create(new InetSocketAddress("127.0.0.1", port), 32);
        server.setExecutor(workers);
        server.createContext("/", this::handle);
    }

    public void start() {
        server.start();
    }

    public URI uri() {
        return URI.create("http://localhost:" + server.getAddress().getPort() + "/");
    }

    public void close() {
        server.stop(1);
        workers.shutdownNow();
    }

    private void handle(HttpExchange x) {
        try {
            headers(x);
            String host = x.getRequestHeaders().getFirst("Host");
            int port = server.getAddress().getPort();
            if (!trusted(x)
                    && !Set.of("localhost:" + port, "127.0.0.1:" + port)
                            .contains(host == null ? "" : host))
                throw new RequestError(403, "이 PC의 바로가기로 접속해 주세요.");
            String path = x.getRequestURI().getPath();
            String method = x.getRequestMethod();
            if (path.equals("/api/health") && method.equals("GET")) {
                send(x, 200, Map.of("application", "muse", "backend", "Java JDBC / Oracle"));
            } else if (path.startsWith("/api/")) {
                User user = user(x);
                if (method.equals("POST")) authorizeMutation(x, user);
                else if (!method.equals("GET")) throw new RequestError(405, "지원하지 않는 요청입니다.");
                api(x, path, method, user);
            } else if (method.equals("GET")) {
                String resource =
                        switch (path) {
                            case "/", "/index.html" -> "index.html";
                            case "/app.js" -> "app.js";
                            case "/styles.css" -> "styles.css";
                            case "/favicon.svg" -> "favicon.svg";
                            default -> throw new RequestError(404, "페이지를 찾을 수 없습니다.");
                        };
                try (InputStream in = WebServer.class.getResourceAsStream("/web/" + resource)) {
                    if (in == null) throw new RequestError(404, "웹 파일을 찾을 수 없습니다.");
                    String type =
                            resource.endsWith(".js")
                                    ? "text/javascript"
                                    : resource.endsWith(".css")
                                            ? "text/css"
                                            : resource.endsWith(".svg")
                                                    ? "image/svg+xml"
                                                    : "text/html";
                    bytes(x, 200, type + "; charset=utf-8", in.readAllBytes());
                }
            } else throw new RequestError(405, "지원하지 않는 요청입니다.");
        } catch (RequestError e) {
            error(x, e.status, e.getMessage());
        } catch (AppException | IllegalArgumentException | JsonParseException e) {
            error(x, 400, e.getMessage());
        } catch (Exception e) {
            System.err.println("muse web: " + e.getClass().getSimpleName());
            error(x, 500, "요청을 완료하지 못했어요. Oracle 연결을 확인하고 다시 시도해 주세요.");
        } finally {
            x.close();
        }
    }

    private void headers(HttpExchange x) {
        Headers h = x.getResponseHeaders();
        h.set("Cache-Control", "no-store");
        h.set("X-Content-Type-Options", "nosniff");
        h.set("Referrer-Policy", "strict-origin-when-cross-origin");
        h.set(
                "Content-Security-Policy",
                "default-src 'self'; script-src 'self' https://www.youtube.com https://s.ytimg.com;"
                    + " style-src 'self' 'unsafe-inline'; img-src 'self' https: data:; frame-src"
                    + " https://www.youtube.com https://www.youtube-nocookie.com; connect-src"
                    + " 'self' https://*.youtube.com https://*.google.com"
                    + " https://*.googlevideo.com; media-src 'self' blob:; frame-ancestors 'none';"
                    + " base-uri 'none'; form-action 'self'");
    }

    private void authorizeMutation(HttpExchange x, User user) {
        String origin = x.getRequestHeaders().getFirst("Origin");
        int port = server.getAddress().getPort();
        if (origin != null
                && !Set.of("http://localhost:" + port, "http://127.0.0.1:" + port, publicOrigin)
                        .contains(origin)) throw new RequestError(403, "외부 페이지의 변경 요청을 허용하지 않습니다.");
        if (!user.token().equals(x.getRequestHeaders().getFirst("X-Muse-Token")))
            throw new RequestError(403, "페이지를 새로고침한 뒤 다시 시도해 주세요.");
    }

    private Map<String, Object> pass(User user) throws Exception {
        PassStatus status = user.membership().status();
        return Map.of(
                "active",
                status.active(),
                "remainingSeconds",
                status.active()
                        ? Math.max(
                                0,
                                Duration.between(status.databaseNow(), status.expiresAt())
                                        .toSeconds())
                        : 0,
                "expiresAt",
                status.expiresAt() == null ? "" : status.expiresAt().toString());
    }

    private void api(HttpExchange x, String path, String method, User user) throws Exception {
        Map<String, String> q = query(x);
        if (method.equals("GET")) {
            switch (path) {
                case "/api/state" -> {
                    List<Map<String, Object>> tracks = new ArrayList<>();
                    for (MediaTrack track : user.library().catalog()) {
                        Song s = track.song();
                        Map<String, Object> row = new LinkedHashMap<>();
                        row.put("id", s.id());
                        row.put("title", s.title());
                        row.put("artists", s.artists());
                        row.put("album", s.album());
                        row.put("genre", s.genre());
                        row.put("seconds", s.seconds());
                        row.put("coverUrl", track.coverUrl());
                        row.put("hasAudio", track.playable());
                        tracks.add(row);
                    }
                    send(
                            x,
                            200,
                            Map.of(
                                    "tracks",
                                    tracks,
                                    "favorites",
                                    user.favorites().ids(),
                                    "playlists",
                                    user.playlists().mine(),
                                    "publicPlaylists",
                                    user.playlists().discover(""),
                                    "pass",
                                    pass(user),
                                    "csrfToken",
                                    user.token(),
                                    "nickname",
                                    user.member().nickname()));
                }
                case "/api/pass" -> send(x, 200, pass(user));
                case "/api/album" -> {
                    long id = number(q, "id");
                    visible(user, id);
                    send(x, 200, new AlbumService().load(id, false));
                }
                case "/api/playlist" -> send(x, 200, user.playlists().detail(number(q, "id")));
                case "/api/play" -> {
                    long id = number(q, "id");
                    MediaTrack track = visible(user, id);
                    Map<String, Object> result = new LinkedHashMap<>();
                    result.put("pass", pass(user));
                    result.put("track", track.song());
                    if (track.playable()) {
                        user.library().authorize(id);
                        result.put("audioUrl", "/api/audio?id=" + id);
                    } else {
                        OnlineVideo video = videos.resolve(id);
                        if (!video.hasVideo())
                            throw new RequestError(404, "공식 영상 주소가 아직 연결되지 않았어요.");
                        result.put("video", video);
                    }
                    send(x, 200, result);
                }
                case "/api/audio" -> audio(x, number(q, "id"), user);
                default -> throw new RequestError(404, "요청을 찾을 수 없습니다.");
            }
            return;
        }
        if (path.equals("/api/upload")) {
            upload(x, user);
            return;
        }
        JsonObject body = body(x);
        switch (path) {
            case "/api/favorite" -> {
                long id = number(body, "id");
                visible(user, id);
                user.favorites().set(id, bool(body, "value"));
            }
            case "/api/playlist" -> {
                switch (text(body, "action")) {
                    case "create" -> {
                        long id =
                                user.playlists()
                                        .create(
                                                text(body, "title"),
                                                text(body, "description"),
                                                bool(body, "isPublic"));
                        send(x, 200, Map.of("id", id));
                        return;
                    }
                    case "edit" ->
                            user.playlists()
                                    .edit(
                                            number(body, "id"),
                                            text(body, "title"),
                                            text(body, "description"),
                                            bool(body, "isPublic"));
                    case "delete" -> user.playlists().delete(number(body, "id"));
                    case "add" -> {
                        long song = number(body, "songId");
                        visible(user, song);
                        user.playlists().add(number(body, "id"), song);
                    }
                    case "remove" ->
                            user.playlists().remove(number(body, "id"), number(body, "songId"));
                    case "move" ->
                            user.playlists()
                                    .move(
                                            number(body, "id"),
                                            number(body, "songId"),
                                            body.get("direction").getAsInt());
                    case "like" -> user.playlists().like(number(body, "id"), bool(body, "value"));
                    default -> throw new RequestError(400, "목록 작업을 확인해 주세요.");
                }
            }
            case "/api/membership" -> {
                if (text(body, "action").equals("purchase"))
                    user.membership().purchase(text(body, "requestId"));
                else if (text(body, "action").equals("cancel")) user.membership().cancelLatest();
                else throw new RequestError(400, "이용권 작업을 확인해 주세요.");
                send(x, 200, pass(user));
                return;
            }
            case "/api/video" -> {
                if (defaultUser == null) throw new RequestError(403, "공개 보관함의 공통 영상은 변경할 수 없습니다.");
                long id = number(body, "id");
                visible(user, id);
                String video = OnlineVideoService.videoId(text(body, "url"));
                if (video == null)
                    throw new RequestError(
                            400, "https://www.youtube.com/watch?v= 형식의 공식 영상 주소를 입력해 주세요.");
                videos.save(id, videos.metadata(video), text(body, "kind"));
            }
            default -> throw new RequestError(404, "요청을 찾을 수 없습니다.");
        }
        send(x, 200, Map.of("ok", true));
    }

    private MediaTrack visible(User user, long id) throws Exception {
        return user.library().catalog().stream()
                .filter(t -> t.song().id() == id)
                .findFirst()
                .orElseThrow(() -> new RequestError(404, "현재 보관함에서 곡을 찾을 수 없습니다."));
    }

    private void upload(HttpExchange x, User user) throws Exception {
        String encoded = x.getRequestHeaders().getFirst("X-Muse-Metadata");
        if (encoded == null || encoded.length() > 40000)
            throw new RequestError(400, "곡 정보를 확인해 주세요.");
        var draft =
                json.fromJson(
                        new String(Base64.getDecoder().decode(encoded), StandardCharsets.UTF_8),
                        MusicUploadService.Draft.class);
        draft = MusicUploadService.validate(draft);
        Files.createDirectories(Path.of("tmp/web-uploads"));
        Path temp = Files.createTempFile(Path.of("tmp/web-uploads"), "upload-", ".mp3");
        try {
            try (OutputStream out = Files.newOutputStream(temp)) {
                byte[] buffer = new byte[32768];
                long size = 0;
                int read;
                while ((read = x.getRequestBody().read(buffer)) >= 0) {
                    size += read;
                    if (size > 100_000_000) throw new RequestError(413, "MP3는 100MB까지 등록할 수 있어요.");
                    out.write(buffer, 0, read);
                }
            }
            long id = new MusicUploadService(user.member()).upload(draft, temp);
            send(x, 200, Map.of("id", id));
        } finally {
            Files.deleteIfExists(temp);
        }
    }

    private void audio(HttpExchange x, long id, User user) throws Exception {
        visible(user, id);
        var allowed = user.library().authorize(id);
        String resource = allowed.track().resource();
        Path file;
        boolean local = resource.startsWith("local-audio/");
        if (local) file = Path.of("config/audio", resource.substring("local-audio/".length()));
        else {
            Path dir = Path.of(".runtime/web-audio");
            Files.createDirectories(dir);
            file = dir.resolve(Path.of(resource).getFileName());
            synchronized (this) {
                if (!Files.exists(file))
                    try (InputStream in =
                            WebServer.class.getClassLoader().getResourceAsStream(resource)) {
                        if (in == null) throw new RequestError(404, "음원 파일을 찾을 수 없어요.");
                        Files.copy(in, file);
                    }
            }
        }
        boolean preview = !allowed.pass().active();
        if (preview) file = preview(file);
        long length = Files.size(file), start = 0, end = length - 1;
        String range = x.getRequestHeaders().getFirst("Range");
        int status = 200;
        if (range != null) {
            try {
                if (!range.matches("bytes=[0-9]*-[0-9]*")) throw new IllegalArgumentException();
                String[] ends = range.substring(6).split("-", -1);
                if (ends[0].isEmpty()) start = Math.max(0, length - Long.parseLong(ends[1]));
                else {
                    start = Long.parseLong(ends[0]);
                    if (!ends[1].isEmpty()) end = Math.min(end, Long.parseLong(ends[1]));
                }
                if (start < 0 || start >= length || end < start)
                    throw new IllegalArgumentException();
                status = 206;
            } catch (IllegalArgumentException e) {
                x.getResponseHeaders().set("Content-Range", "bytes */" + length);
                x.sendResponseHeaders(416, -1);
                return;
            }
        }
        x.getResponseHeaders().set("Content-Type", preview ? "audio/wav" : "audio/mpeg");
        x.getResponseHeaders().set("Accept-Ranges", "bytes");
        if (status == 206)
            x.getResponseHeaders()
                    .set("Content-Range", "bytes " + start + "-" + end + "/" + length);
        x.sendResponseHeaders(status, end - start + 1);
        try (RandomAccessFile input = new RandomAccessFile(file.toFile(), "r")) {
            input.seek(start);
            byte[] buffer = new byte[32768];
            long remaining = end - start + 1;
            while (remaining > 0) {
                int n = input.read(buffer, 0, (int) Math.min(buffer.length, remaining));
                if (n < 0) break;
                x.getResponseBody().write(buffer, 0, n);
                remaining -= n;
            }
        }
    }

    private synchronized Path preview(Path file) throws Exception {
        Path folder = Path.of(".runtime/web-preview");
        Files.createDirectories(folder);
        String name =
                file.getFileName()
                        + "-"
                        + Files.size(file)
                        + "-"
                        + Files.getLastModifiedTime(file).toMillis()
                        + ".wav";
        Path output = folder.resolve(name);
        if (!Files.exists(output)) {
            Path temp = Files.createTempFile(folder, "preview-", ".wav");
            try (AudioInputStream source = AudioSystem.getAudioInputStream(file.toFile())) {
                AudioFormat f = source.getFormat();
                AudioFormat pcm =
                        new AudioFormat(
                                AudioFormat.Encoding.PCM_SIGNED,
                                f.getSampleRate(),
                                16,
                                f.getChannels(),
                                f.getChannels() * 2,
                                f.getSampleRate(),
                                false);
                try (AudioInputStream decoded = AudioSystem.getAudioInputStream(pcm, source)) {
                    byte[] data =
                            decoded.readNBytes(
                                    Math.toIntExact(
                                            (long) (pcm.getFrameRate() * 60) * pcm.getFrameSize()));
                    try (AudioInputStream limited =
                            new AudioInputStream(
                                    new ByteArrayInputStream(data),
                                    pcm,
                                    data.length / pcm.getFrameSize())) {
                        AudioSystem.write(limited, AudioFileFormat.Type.WAVE, temp.toFile());
                    }
                }
                Files.move(temp, output, StandardCopyOption.REPLACE_EXISTING);
            } finally {
                Files.deleteIfExists(temp);
            }
        }
        return output;
    }

    private boolean trusted(HttpExchange x) {
        return gatewaySecret.length() >= 48
                && gatewaySecret.equals(x.getRequestHeaders().getFirst("X-Muse-Gateway"));
    }

    private static String nonce() {
        byte[] bytes = new byte[32];
        new SecureRandom().nextBytes(bytes);
        return HexFormat.of().formatHex(bytes);
    }

    private User user(HttpExchange x) throws Exception {
        if (defaultUser != null) return defaultUser;
        String cookie = x.getRequestHeaders().getFirst("Cookie"), sid = null;
        if (cookie != null)
            for (String piece : cookie.split(";")) {
                String[] pair = piece.strip().split("=", 2);
                if (pair.length == 2 && pair[0].equals("muse_browser")) {
                    String value = pair[1];
                    if (value.startsWith("\"") && value.endsWith("\""))
                        value = value.substring(1, value.length() - 1);
                    if (value.matches("[a-f0-9]{64}")) sid = value;
                }
            }
        Path folder = profilesDir;
        Files.createDirectories(folder);
        if (sid == null
                || (!users.containsKey(sid)
                        && !Files.exists(folder.resolve(sid + ".properties")))) {
            if (!x.getRequestMethod().equals("GET")
                    || !x.getRequestURI().getPath().equals("/api/state"))
                throw new RequestError(403, "페이지를 새로고침하고 보관함을 다시 열어 주세요.");
            if (users.size() >= 500) throw new RequestError(429, "잠시 후 다시 접속해 주세요.");
            sid = nonce();
            x.getResponseHeaders()
                    .add(
                            "Set-Cookie",
                            "muse_browser="
                                    + sid
                                    + "; HttpOnly; SameSite=Lax; Path=/; Max-Age=31536000"
                                    + (trusted(x) ? "; Secure" : ""));
        }
        synchronized (users) {
            User user = users.get(sid);
            if (user == null) {
                Member member =
                        new LocalProfileService().resolve(folder.resolve(sid + ".properties"));
                user = new User(member, nonce());
                users.put(sid, user);
            }
            return user;
        }
    }

    private JsonObject body(HttpExchange x) throws IOException {
        byte[] bytes = x.getRequestBody().readNBytes(65537);
        if (bytes.length > 65536) throw new RequestError(413, "입력 내용이 너무 깁니다.");
        JsonElement parsed = JsonParser.parseString(new String(bytes, StandardCharsets.UTF_8));
        if (!parsed.isJsonObject()) throw new RequestError(400, "입력 내용을 확인해 주세요.");
        return parsed.getAsJsonObject();
    }

    private static String text(JsonObject b, String key) {
        return b.has(key) && !b.get(key).isJsonNull() ? b.get(key).getAsString() : "";
    }

    private static boolean bool(JsonObject b, String key) {
        return b.has(key) && b.get(key).getAsBoolean();
    }

    private static long number(JsonObject b, String key) {
        return positive(Long.parseLong(text(b, key)));
    }

    private static long number(Map<String, String> q, String key) {
        return positive(Long.parseLong(q.getOrDefault(key, "0")));
    }

    private static long positive(long value) {
        if (value <= 0) throw new RequestError(400, "번호를 확인해 주세요.");
        return value;
    }

    private static Map<String, String> query(HttpExchange x) {
        Map<String, String> values = new HashMap<>();
        String query = x.getRequestURI().getRawQuery();
        if (query != null)
            for (String part : query.split("&")) {
                String[] pair = part.split("=", 2);
                values.put(
                        URLDecoder.decode(pair[0], StandardCharsets.UTF_8),
                        pair.length == 1 ? "" : URLDecoder.decode(pair[1], StandardCharsets.UTF_8));
            }
        return values;
    }

    private void send(HttpExchange x, int status, Object value) throws IOException {
        bytes(
                x,
                status,
                "application/json; charset=utf-8",
                json.toJson(value).getBytes(StandardCharsets.UTF_8));
    }

    private static void bytes(HttpExchange x, int status, String type, byte[] body)
            throws IOException {
        x.getResponseHeaders().set("Content-Type", type);
        x.sendResponseHeaders(status, body.length);
        x.getResponseBody().write(body);
    }

    private void error(HttpExchange x, int status, String message) {
        try {
            send(x, status, Map.of("error", message == null ? "요청을 확인해 주세요." : message));
        } catch (IOException ignored) {
        }
    }

    private static final class RequestError extends RuntimeException {
        final int status;

        RequestError(int status, String message) {
            super(message);
            this.status = status;
        }
    }
}
