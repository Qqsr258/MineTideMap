package net.minetide.shop;

import com.sun.net.httpserver.HttpExchange;
import com.sun.net.httpserver.HttpServer;
import java.io.IOException;
import java.net.InetSocketAddress;
import java.net.URI;
import java.net.URISyntaxException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.HexFormat;
import java.util.UUID;
import org.bukkit.entity.Player;

final class LanguagePack implements AutoCloseable {
    private static final UUID PACK_ID = UUID.nameUUIDFromBytes("minetide:language".getBytes(StandardCharsets.UTF_8));
    private final byte[] sha1;
    private final String path;
    private final String publicUrl;
    private final HttpServer http;

    static LanguagePack load(MineTideShop plugin) throws IOException {
        if (plugin.getServer().getServerResourcePack() != null) {
            plugin.getLogger().info("Using the resource pack configured in server.properties.");
            return null;
        }
        Path zip = plugin.getDataFolder().toPath().resolve("resources.zip");
        if (!Files.isRegularFile(zip)) {
            plugin.getLogger().warning("Place the MineTide language pack at " + zip + " to offer it on join.");
            return null;
        }
        var config = plugin.getConfig();
        String bindIp = plugin.getServer().getIp();
        int defaultPort = plugin.getServer().getPort() < 65535 ? plugin.getServer().getPort() + 1 : 0;
        int port = config.getInt("language-pack.port", defaultPort);
        var pack = new LanguagePack(Files.readAllBytes(zip), bindIp, port,
            config.getString("language-pack.public-url", "").trim());
        plugin.getLogger().info(pack.http == null ? "Using the configured MineTide language pack URL."
                : "Serving the MineTide language pack on TCP port " + pack.http.getAddress().getPort() + pack.path);
        return pack;
    }

    LanguagePack(byte[] bytes, String bindIp, int port, String publicUrl) throws IOException {
        try {
            sha1 = MessageDigest.getInstance("SHA-1").digest(bytes);
        } catch (NoSuchAlgorithmException impossible) {
            throw new IllegalStateException(impossible);
        }
        path = "/minetide/" + HexFormat.of().formatHex(sha1) + ".zip";
        this.publicUrl = publicUrl;
        if (!publicUrl.isEmpty()) {
            URI uri = URI.create(publicUrl);
            if (!("http".equalsIgnoreCase(uri.getScheme()) || "https".equalsIgnoreCase(uri.getScheme()))
                    || uri.getHost() == null || uri.getFragment() != null || uri.getUserInfo() != null)
                throw new IllegalArgumentException("language-pack.public-url must be an absolute HTTP(S) pack URL");
            http = null;
            return;
        }
        var address = bindIp == null || bindIp.isBlank() ? new InetSocketAddress(port) : new InetSocketAddress(bindIp, port);
        http = HttpServer.create(address, 16);
        http.createContext(path, exchange -> serve(exchange, bytes));
        http.start();
    }

    private void serve(HttpExchange exchange, byte[] bytes) throws IOException {
        try (exchange) {
            if (!path.equals(exchange.getRequestURI().getRawPath()) || exchange.getRequestURI().getRawQuery() != null) {
                exchange.sendResponseHeaders(404, -1);
                return;
            }
            String method = exchange.getRequestMethod();
            if (!method.equals("GET") && !method.equals("HEAD")) {
                exchange.getResponseHeaders().set("Allow", "GET, HEAD");
                exchange.sendResponseHeaders(405, -1);
                return;
            }
            var headers = exchange.getResponseHeaders();
            headers.set("Content-Type", "application/zip");
            headers.set("Cache-Control", "public, max-age=31536000, immutable");
            if (method.equals("HEAD")) {
                headers.set("Content-Length", Integer.toString(bytes.length));
                exchange.sendResponseHeaders(200, -1);
                return;
            }
            exchange.sendResponseHeaders(200, bytes.length);
            exchange.getResponseBody().write(bytes);
        }
    }

    String url(InetSocketAddress virtualHost) {
        if (http == null) return publicUrl;
        if (virtualHost == null) return null;
        try {
            return new URI("http", null, virtualHost.getHostString(), http.getAddress().getPort(), path, null, null).toASCIIString();
        } catch (URISyntaxException invalidHost) {
            return null;
        }
    }

    void offer(Player player) {
        String url = url(player.getVirtualHost());
        String prompt = player.locale().getLanguage().equals("zh") ? "MineTide 地图语言" : "MineTide map translations";
        if (url != null) player.addResourcePack(PACK_ID, url, sha1, prompt, false);
    }

    @Override public void close() {
        if (http != null) http.stop(0);
    }
}
