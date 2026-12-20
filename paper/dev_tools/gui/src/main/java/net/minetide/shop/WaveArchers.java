package net.minetide.shop;

import org.bukkit.GameMode;
import org.bukkit.Material;
import org.bukkit.NamespacedKey;
import org.bukkit.entity.Player;
import org.bukkit.entity.Skeleton;
import org.bukkit.event.EventHandler;
import org.bukkit.event.Listener;
import org.bukkit.event.player.PlayerAdvancementDoneEvent;
import org.bukkit.inventory.ItemStack;

/** The datapack owns routing and shot cadence. Paper supplies the native shot. */
final class WaveArchers implements Listener {
    private static final NamespacedKey REQUEST = new NamespacedKey("mttide", "archer/request");

    @EventHandler
    public void onShotRequest(PlayerAdvancementDoneEvent event) {
        if (!REQUEST.equals(event.getAdvancement().getKey())) return;
        Player witness = event.getPlayer();
        for (Skeleton archer : witness.getWorld().getNearbyEntitiesByType(
                Skeleton.class, witness.getLocation(), 12, mob ->
                        mob.getScoreboardTags().contains("mt_bow_request")
                        && mob.getScoreboardTags().contains("mt_ranged")
                        && mob.getScoreboardTags().contains("mt_tide"))) {
            archer.addScoreboardTag("mt_bow_native");
            Player target = null;
            double nearest = 12 * 12;
            var origin = archer.getLocation();
            for (Player candidate : archer.getWorld().getNearbyPlayers(origin, 12)) {
                GameMode mode = candidate.getGameMode();
                if (candidate.isDead() || mode == GameMode.CREATIVE || mode == GameMode.SPECTATOR
                        || !candidate.getScoreboardTags().contains("mt_ready")) continue;
                double distance = origin.distanceSquared(candidate.getLocation());
                if (distance <= nearest && archer.hasLineOfSight(candidate)) {
                    nearest = distance;
                    target = candidate;
                }
            }
            if (target == null) continue;
            var equipment = archer.getEquipment();
            ItemStack restingBow = equipment.getItemInMainHand();
            try {
                equipment.setItemInMainHand(new ItemStack(Material.BOW), true);
                archer.rangedAttack(target, 1.0F);
                archer.addScoreboardTag("mt_bow_fired");
            } finally {
                equipment.setItemInMainHand(restingBow, true);
            }
        }
    }
}
