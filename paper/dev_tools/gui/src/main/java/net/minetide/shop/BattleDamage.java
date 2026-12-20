package net.minetide.shop;

import org.bukkit.Server;
import org.bukkit.command.CommandSender;
import org.bukkit.entity.Player;
import org.bukkit.event.EventHandler;
import org.bukkit.event.EventPriority;
import org.bukkit.event.Listener;
import org.bukkit.event.entity.EntityDamageEvent;
import org.bukkit.event.entity.EntityDamageEvent.DamageModifier;

/** Captures the final damage of each individual PvP hit while pre-hit vitals are available. */
final class BattleDamage implements Listener {
    private final CommandSender silentSender;

    BattleDamage(Server server) {
        silentSender = server.createCommandSender(message -> {});
    }

    @SuppressWarnings("deprecation")
    @EventHandler(priority = EventPriority.MONITOR, ignoreCancelled = true)
    public void onDamage(EntityDamageEvent event) {
        if (!(event.getEntity() instanceof Player victim)
                || !(event.getDamageSource().getCausingEntity() instanceof Player attacker)
                || victim.equals(attacker) || !victim.getScoreboardTags().contains("mtg.kitted")
                || !attacker.getScoreboardTags().contains("mtg.kitted")) return;

        double healthLoss = Math.min(victim.getHealth(), Math.max(0, event.getFinalDamage()));
        double absorptionLoss = event.isApplicable(DamageModifier.ABSORPTION)
                ? Math.min(victim.getAbsorptionAmount(), Math.max(0, -event.getDamage(DamageModifier.ABSORPTION)))
                : 0;
        long loss = Math.round((healthLoss + absorptionLoss) * 1000);
        if (loss <= 0) return;
        var server = victim.getServer();
        server.dispatchCommand(silentSender, "minecraft:execute as " + victim.getUniqueId()
                + " run function mtach:damage/paper {attacker:\"" + attacker.getUniqueId() + "\",loss:" + loss + "}");
    }
}
