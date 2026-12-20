package net.minetide.shop;

import java.util.List;
import java.util.UUID;
import org.bukkit.GameEvent;
import org.bukkit.NamespacedKey;
import org.bukkit.entity.Player;
import org.bukkit.command.CommandSender;
import org.bukkit.entity.WindCharge;
import org.bukkit.event.EventHandler;
import org.bukkit.event.EventPriority;
import org.bukkit.event.Listener;
import org.bukkit.event.entity.ProjectileLaunchEvent;
import org.bukkit.event.world.GenericGameEvent;
import org.bukkit.persistence.PersistentDataType;
import org.bukkit.plugin.java.JavaPlugin;

/** Bind a wind charge's distance qualification to the same vibration consumed by the gate. */
final class GateWindDistance implements Listener {
    private final JavaPlugin plugin;
    private final NamespacedKey origin;
    private final CommandSender silentSender;

    GateWindDistance(JavaPlugin plugin) {
        this.plugin = plugin;
        silentSender = plugin.getServer().createCommandSender(message -> {});
        origin = new NamespacedKey(plugin, "wind_launch");
    }

    @EventHandler(priority = EventPriority.MONITOR, ignoreCancelled = true)
    public void onLaunch(ProjectileLaunchEvent event) {
        if (!(event.getEntity() instanceof WindCharge shot) || !(shot.getShooter() instanceof Player player)
                || !player.getScoreboardTags().contains("mtg.play")) return;
        var pos = player.getLocation();
        shot.getPersistentDataContainer().set(origin, PersistentDataType.LIST.doubles(),
                List.of(pos.getX(), pos.getY(), pos.getZ()));
    }

    @EventHandler(priority = EventPriority.MONITOR, ignoreCancelled = true)
    public void onLand(GenericGameEvent event) {
        if (event.isAsynchronous() || event.getEvent() != GameEvent.PROJECTILE_LAND
                || !(event.getEntity() instanceof WindCharge shot)) return;
        var start = shot.getPersistentDataContainer().get(origin, PersistentDataType.LIST.doubles());
        if (start == null || start.size() != 3) return;
        var target = event.getLocation().getBlock().getLocation().add(0.5, 0.5, 0.5);
        double dx = target.getX() - start.get(0);
        double dy = target.getY() - start.get(1);
        double dz = target.getZ() - start.get(2);
        if (dx * dx + dy * dy + dz * dz <= 64.0) return;
        UUID id = shot.getUniqueId();
        long high = id.getMostSignificantBits(), low = id.getLeastSignificantBits();
        String match = "{id:[I;" + (int) (high >> 32) + "," + (int) high + "," + (int) (low >> 32) + "," + (int) low + "]}";
        String coords = target.getX() + " " + target.getY() + " " + target.getZ();
        var server = plugin.getServer();
        server.dispatchCommand(silentSender, "minecraft:execute if data storage mtnpc:wind_targets blocks.\"" + coords
                + "\" run data modify storage mtach:gate distant append value " + match);
        server.getScheduler().runTaskLater(plugin, () -> server.dispatchCommand(silentSender,
                "minecraft:data remove storage mtach:gate distant[" + match + "]"), 20L);
    }
}
