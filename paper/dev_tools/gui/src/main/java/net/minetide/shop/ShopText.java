package net.minetide.shop;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.HexFormat;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import net.kyori.adventure.text.Component;

final class ShopText {
    private static final Map<String, String> KEYS = new ConcurrentHashMap<>();

    static Component phrase(String chinese, Component... arguments) {
        String key = KEYS.computeIfAbsent(chinese, ShopText::languageKey);
        return Component.translatable(key, chinese, arguments);
    }

    private static String languageKey(String chinese) {
        try {
            byte[] digest = MessageDigest.getInstance("SHA-1").digest(chinese.getBytes(StandardCharsets.UTF_8));
            return "minetide.text." + HexFormat.of().formatHex(digest, 0, 6);
        } catch (NoSuchAlgorithmException impossible) {
            throw new IllegalStateException(impossible);
        }
    }
}
