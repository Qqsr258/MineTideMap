package net.minetide.shop;

import org.bukkit.NamespacedKey;
import org.bukkit.block.Block;
import org.bukkit.block.BlockFace;
import org.bukkit.entity.Villager;
import org.bukkit.event.EventHandler;
import org.bukkit.event.EventPriority;
import org.bukkit.event.Listener;
import org.bukkit.event.block.Action;
import org.bukkit.event.block.BlockBreakEvent;
import org.bukkit.event.player.PlayerInteractEvent;
import org.bukkit.inventory.EquipmentSlot;

/** Handles clients that target the station block directly, including at block reach. */
final class AnvilInteraction implements Listener {
    private static final NamespacedKey OVERWORLD = NamespacedKey.minecraft("overworld");
    private final MineTideShop plugin;

    AnvilInteraction(MineTideShop plugin) {
        this.plugin = plugin;
    }

    private static String wing(Block block) {
        if (block == null || (block.getY() != 78 && block.getY() != 77) || !OVERWORLD.equals(block.getWorld().getKey())) return null;
        return switch (block.getType()) {
            case ANVIL, CHIPPED_ANVIL, DAMAGED_ANVIL -> {
                if (block.getY()==77 && block.getZ()==141) {
                    if (block.getX()==49) yield smithAt(block,BlockFace.NORTH,"north");
                    if (block.getX()==111) yield smithAt(block,BlockFace.NORTH,"east");
                }
                if (block.getX() == 36 && block.getZ() == 21) yield smithAt(block, BlockFace.NORTH, "north");
                if (block.getX() == 107 && block.getZ() == 92) yield smithAt(block, BlockFace.EAST, "east");
                if (block.getX() == 50 && block.getZ() == 113) yield smithAt(block, BlockFace.NORTH, "north");
                if (block.getX() == 80 && block.getZ() == 113) yield smithAt(block, BlockFace.NORTH, "east");
                yield null;
            }
            default -> null;
        };
    }

    private static String smithAt(Block anvil, BlockFace face, String wing) {
        var feet = anvil.getRelative(face).getLocation().add(.5, 0, .5);
        String tag = "station_" + wing + "_smith";
        return anvil.getWorld().getNearbyEntities(feet, .25, .25, .25, entity ->
                entity instanceof Villager && entity.getScoreboardTags().contains(tag)
                && entity.getLocation().distanceSquared(feet) <= .0625).isEmpty() ? null : wing;
    }

    @EventHandler(priority = EventPriority.HIGHEST)
    public void onInteract(PlayerInteractEvent event) {
        Action action = event.getAction();
        if (action != Action.LEFT_CLICK_BLOCK && action != Action.RIGHT_CLICK_BLOCK) return;
        String wing = wing(event.getClickedBlock());
        if (wing == null) return;
        event.setCancelled(true);
        if (event.getHand() != EquipmentSlot.HAND) return;
        String function = action == Action.LEFT_CLICK_BLOCK ? "left_" : "use_";
        var server = plugin.getServer();
        server.dispatchCommand(server.getConsoleSender(), "minecraft:execute as " + event.getPlayer().getUniqueId()
                + " at @s run function mtnpc:forge/" + function + wing);
    }

    @EventHandler(priority = EventPriority.HIGHEST)
    public void onBreak(BlockBreakEvent event) {
        if (wing(event.getBlock()) != null) event.setCancelled(true);
    }
}
