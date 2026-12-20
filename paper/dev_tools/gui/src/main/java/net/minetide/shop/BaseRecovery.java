package net.minetide.shop;

import org.bukkit.NamespacedKey;
import org.bukkit.attribute.Attribute;
import org.bukkit.event.EventHandler;
import org.bukkit.event.Listener;
import org.bukkit.event.player.PlayerAdvancementDoneEvent;

final class BaseRecovery implements Listener {
    private static final NamespacedKey PULSE = new NamespacedKey("mtgame", "recovery/pulse");

    @EventHandler
    public void onPulse(PlayerAdvancementDoneEvent event) {
        if (!PULSE.equals(event.getAdvancement().getKey())) return;
        var player = event.getPlayer();
        var board = player.getServer().getScoreboardManager().getMainScoreboard();
        var requests = board.getObjective("mtg.home_heal");
        var maximum = player.getAttribute(Attribute.MAX_HEALTH);
        if (requests == null || maximum == null || player.isDead()) return;
        var pending = requests.getScore(player.getName());
        if (!pending.isScoreSet() || pending.getScore() != 1) return;
        player.setHealth(Math.min(maximum.getValue(), player.getHealth() + 2.0));
        player.setFoodLevel(Math.min(20, player.getFoodLevel() + 2));
        pending.resetScore();
    }
}
