package net.minetide.shop;

import java.util.List;
import org.bukkit.GameEvent;
import org.bukkit.Material;
import org.bukkit.NamespacedKey;
import org.bukkit.block.data.Powerable;
import org.bukkit.entity.Player;
import org.bukkit.event.EventHandler;
import org.bukkit.event.EventPriority;
import org.bukkit.event.Listener;
import org.bukkit.event.world.GenericGameEvent;

final class ButtonActivation implements Listener {
    private record Position(int x, int y, int z) {}

    private static final NamespacedKey OVERWORLD = NamespacedKey.minecraft("overworld");
    private static final List<Position> BUTTONS = List.of(
            new Position(46, 84, 80),
            new Position(89, 79, 48),
            new Position(48, 84, 49),
            new Position(88, 86, 51)
    );

    @EventHandler(priority = EventPriority.MONITOR)
    public void onActivation(GenericGameEvent event) {
        // ButtonBlock emits this event after powering on, carrying the pressing player.
        // An explosion has no player source. A second click on a powered button emits no event.
        if (event.getEvent() != GameEvent.BLOCK_ACTIVATE || !(event.getEntity() instanceof Player player)
                || event.isAsynchronous() || !OVERWORLD.equals(event.getWorld().getKey())) return;
        var block = event.getLocation().getBlock();
        if (block.getType() != Material.POLISHED_BLACKSTONE_BUTTON
                || !(block.getBlockData() instanceof Powerable state) || !state.isPowered()) return;
        int index = BUTTONS.indexOf(new Position(block.getX(), block.getY(), block.getZ()));
        if (index < 0) return;
        var server = player.getServer();
        server.dispatchCommand(server.getConsoleSender(), "minecraft:execute as " + player.getUniqueId()
                + " at @s run function mtach:explore/press {button:" + (index + 1) + "}");
    }
}
