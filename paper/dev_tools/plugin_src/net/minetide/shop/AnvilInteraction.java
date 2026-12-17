package net.minetide.shop;

import java.util.Collection;
import java.util.Set;
import org.bukkit.Location;
import org.bukkit.Material;
import org.bukkit.NamespacedKey;
import org.bukkit.Server;
import org.bukkit.block.Block;
import org.bukkit.entity.Entity;
import org.bukkit.entity.Villager;
import org.bukkit.event.EventHandler;
import org.bukkit.event.EventPriority;
import org.bukkit.event.Listener;
import org.bukkit.event.block.Action;
import org.bukkit.event.block.BlockBreakEvent;
import org.bukkit.event.block.BlockPlaceEvent;
import org.bukkit.event.player.PlayerBucketEmptyEvent;
import org.bukkit.event.player.PlayerBucketFillEvent;
import org.bukkit.event.player.PlayerInteractEvent;
import org.bukkit.event.server.PluginDisableEvent;
import org.bukkit.inventory.EquipmentSlot;

final class AnvilInteraction implements Listener {
    private static final NamespacedKey OVERWORLD = NamespacedKey.minecraft("overworld");
    private final MineTideShop plugin;
    private final EditorPersistence editor;

    AnvilInteraction(MineTideShop plugin) {
        this.plugin = plugin;
        this.editor = new EditorPersistence(plugin);
        plugin.getServer().getScheduler().runTaskTimer(plugin, this.editor::tick, 1L, 1L);
    }

    private static boolean isAnvil(Material type) {
        return type == Material.ANVIL || type == Material.CHIPPED_ANVIL || type == Material.DAMAGED_ANVIL;
    }

    /**
     * Dynamically resolves whether an anvil block belongs to the north ("north") or east ("east")
     * blacksmith station by scanning nearby Villager station entities within 2.5 blocks.
     * Supports arbitrary (X, Y, Z) base positions and orientations across Classic, Shaft, and Maps 3/4/5.
     */
    private static String wing(Block block) {
        if (block == null || !isAnvil(block.getType())) {
            return null;
        }
        if (!OVERWORLD.equals(block.getWorld().getKey())) {
            return null;
        }

        Location anvilFootCenter = block.getLocation().add(0.5, 0.0, 0.5);
        Collection<Entity> nearby = block.getWorld().getNearbyEntities(
            anvilFootCenter,
            2.5,
            2.0,
            2.5,
            e -> e instanceof Villager
        );
        if (nearby.isEmpty()) {
            return null;
        }

        String bestWing = null;
        double bestDistSq = Double.MAX_VALUE;
        for (Entity entity : nearby) {
            Set<String> tags = entity.getScoreboardTags();
            String candidate = null;
            if (tags.contains("station_north_smith") || tags.contains("north_smith")) {
                candidate = "north";
            } else if (tags.contains("station_east_smith") || tags.contains("east_smith")) {
                candidate = "east";
            }
            if (candidate == null) {
                continue;
            }
            Location loc = entity.getLocation();
            double dy = Math.abs(loc.getY() - anvilFootCenter.getY());
            if (dy > 1.25) {
                continue;
            }
            double dx = loc.getX() - anvilFootCenter.getX();
            double dz = loc.getZ() - anvilFootCenter.getZ();
            double horizSq = dx * dx + dz * dz;
            // Adjacent cardinal (1.0) or diagonal/2-block smith layout (<= 5.0)
            if (horizSq <= 5.0 && horizSq + dy * dy < bestDistSq) {
                bestDistSq = horizSq + dy * dy;
                bestWing = candidate;
            }
        }
        return bestWing;
    }

    @EventHandler(priority = EventPriority.HIGHEST)
    public void onInteract(PlayerInteractEvent event) {
        Action action = event.getAction();
        if (action != Action.LEFT_CLICK_BLOCK && action != Action.RIGHT_CLICK_BLOCK) {
            return;
        }
        String w = wing(event.getClickedBlock());
        if (w == null) {
            return;
        }
        event.setCancelled(true);
        if (event.getHand() != EquipmentSlot.HAND) {
            return;
        }
        String verb = (action == Action.LEFT_CLICK_BLOCK) ? "left_" : "use_";
        Server server = this.plugin.getServer();
        server.dispatchCommand(
            server.getConsoleSender(),
            "minecraft:execute as " + String.valueOf(event.getPlayer().getUniqueId()) + " at @s run function mtnpc:forge/" + verb + w
        );
    }

    @EventHandler(priority = EventPriority.HIGHEST)
    public void onBreak(BlockBreakEvent event) {
        if (wing(event.getBlock()) != null && !event.getPlayer().getScoreboardTags().contains("mtg.editor")) {
            event.setCancelled(true);
        }
    }

    @EventHandler(priority = EventPriority.MONITOR, ignoreCancelled = true)
    public void onEditorPlace(BlockPlaceEvent event) {
        this.editor.handlePlace(event);
    }

    @EventHandler(priority = EventPriority.MONITOR, ignoreCancelled = true)
    public void onEditorBreak(BlockBreakEvent event) {
        this.editor.handleBreak(event);
    }

    @EventHandler(priority = EventPriority.MONITOR, ignoreCancelled = true)
    public void onEditorBucketEmpty(PlayerBucketEmptyEvent event) {
        this.editor.handleBucketEmpty(event);
    }

    @EventHandler(priority = EventPriority.MONITOR, ignoreCancelled = true)
    public void onEditorBucketFill(PlayerBucketFillEvent event) {
        this.editor.handleBucketFill(event);
    }

    @EventHandler
    public void onPluginDisable(PluginDisableEvent event) {
        if (event.getPlugin() == this.plugin) {
            this.editor.flushAllDirty();
        }
    }
}
