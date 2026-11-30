package kr.ac.yumin.playlist.web;

public final class WebApp {
    private WebApp() {}

    public static void main(String[] args) throws Exception {
        int port = Integer.parseInt(System.getProperty("muse.web.port", "8787"));
        WebServer server = new WebServer(null, port);
        Runtime.getRuntime().addShutdownHook(new Thread(server::close));
        server.start();
        System.out.println("muse Chrome: " + server.uri());
    }
}
