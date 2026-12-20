package net.minetide.shop;

import com.destroystokyo.paper.event.server.ServerTickEndEvent;
import com.google.gson.JsonParser;
import io.papermc.paper.event.player.PlayerTrackEntityEvent;
import io.papermc.paper.event.player.PlayerUntrackEntityEvent;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.zip.ZipFile;
import net.minecraft.network.chat.Component;
import net.minecraft.network.chat.contents.TranslatableContents;
import net.minecraft.network.protocol.game.ClientboundSetEntityDataPacket;
import net.minecraft.network.syncher.EntityDataSerializers;
import net.minecraft.network.syncher.SynchedEntityData.DataValue;
import net.minecraft.world.entity.Display;
import org.bukkit.craftbukkit.entity.CraftEntity;
import org.bukkit.craftbukkit.entity.CraftPlayer;
import org.bukkit.entity.Player;
import org.bukkit.entity.TextDisplay;
import org.bukkit.event.EventHandler;
import org.bukkit.event.EventPriority;
import org.bukkit.event.Listener;
import org.bukkit.event.player.PlayerQuitEvent;

/** Resolve shared display text per viewer, including clients without the optional pack. */
final class DisplayLanguage implements Listener {
    private final Map<String, String> english = new HashMap<>(), chinese = new HashMap<>();
    private final Map<Player, Map<Display.TextDisplay, Component>> viewers = new HashMap<>();
    private final Map<Player, Boolean> languages = new HashMap<>();
    private int textId = -1;

    static void register(MineTideShop plugin) throws IOException {
        var file = plugin.getDataFolder().toPath().resolve("resources.zip");
        if (!Files.isRegularFile(file)) return;
        var listener = new DisplayLanguage();
        try (var zip = new ZipFile(file.toFile())) {
            read(zip, "en_us", listener.english);
            read(zip, "zh_cn", listener.chinese);
        }
        plugin.getServer().getPluginManager().registerEvents(listener, plugin);
    }

    private static void read(ZipFile zip, String locale, Map<String, String> entries) throws IOException {
        var file = zip.getEntry("assets/minetide/lang/" + locale + ".json");
        if (file == null) throw new IOException("Missing MineTide language: " + locale);
        try (var reader = new InputStreamReader(zip.getInputStream(file), StandardCharsets.UTF_8)) {
            JsonParser.parseReader(reader).getAsJsonObject().entrySet()
                .forEach(e -> entries.put(e.getKey(), e.getValue().getAsString()));
        }
    }

    @EventHandler(priority = EventPriority.MONITOR, ignoreCancelled = true)
    public void track(PlayerTrackEntityEvent event) {
        if (event.getEntity() instanceof TextDisplay display) {
            viewers.computeIfAbsent(event.getPlayer(), p -> new HashMap<>())
                .put((Display.TextDisplay) ((CraftEntity) display).getHandle(), null);
        }
    }

    @EventHandler
    public void untrack(PlayerUntrackEntityEvent event) {
        var tracked = viewers.get(event.getPlayer());
        if (tracked != null && event.getEntity() instanceof TextDisplay display)
            tracked.remove(((CraftEntity) display).getHandle());
    }

    @EventHandler
    public void quit(PlayerQuitEvent event) {
        viewers.remove(event.getPlayer());
        languages.remove(event.getPlayer());
    }

    // Never change shared entity data or scoreboard values.
    @EventHandler
    public void tick(ServerTickEndEvent event) {
        viewers.forEach((player, tracked) -> {
            boolean zh = player.locale().getLanguage().equals("zh");
            boolean refresh = !Boolean.valueOf(zh).equals(languages.put(player, zh));
            for (var entry : tracked.entrySet()) {
                var entity = entry.getKey();
                Component source = entity.getText();
                if (!refresh && source == entry.getValue()) continue;
                // A command can run after this tick's tracker pass. Wait for the pending
                // vanilla broadcast so it cannot overwrite this viewer's translation.
                if (entity.getEntityData().isDirty()) {
                    entry.setValue(null);
                    continue;
                }
                entry.setValue(source);
                Component text = resolve(source, zh ? chinese : english);
                if (text == source) continue;
                if (textId < 0) {
                    var values = entity.getEntityData().getNonDefaultValues();
                    if (values != null) for (var value : values)
                        if (value.serializer() == EntityDataSerializers.COMPONENT) textId = value.id();
                    if (textId < 0) continue;
                }
                var value = new DataValue<>(textId, EntityDataSerializers.COMPONENT, text);
                ((CraftPlayer) player).getHandle().connection.send(
                    new ClientboundSetEntityDataPacket(entity.getId(), List.of(value)));
            }
        });
    }

    // Use Minecraft's own format parser. Visiting the translated contents expands %s and %%
    // while keeping individual score arguments, line breaks and nested colors intact.
    private static Component resolve(Component source, Map<String, String> dictionary) {
        var contents = source.getContents();
        Component result = source;
        if (contents instanceof TranslatableContents tr && dictionary.containsKey(tr.getKey())) {
            Object[] args = tr.getArgs().clone();
            for (int i = 0; i < args.length; i++)
                if (args[i] instanceof Component child) args[i] = resolve(child, dictionary);
            var expanded = Component.translatableWithFallback(tr.getKey(), dictionary.get(tr.getKey()), args);
            var literal = Component.empty().setStyle(source.getStyle());
            expanded.visit((style, part) -> {
                if (!part.isEmpty()) literal.append(Component.literal(part).setStyle(style));
                return java.util.Optional.empty();
            }, net.minecraft.network.chat.Style.EMPTY);
            result = literal;
        }
        var siblings = source.getSiblings();
        for (int i = 0; i < siblings.size(); i++) {
            Component child = siblings.get(i);
            Component translated = resolve(child, dictionary);
            if (translated != child && result == source) {
                var copy = source.plainCopy().setStyle(source.getStyle());
                copy.getSiblings().addAll(siblings.subList(0, i));
                result = copy;
            }
            if (result != source) result.getSiblings().add(translated);
        }
        return result;
    }
}
