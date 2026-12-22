package net.minetide.shop;

import net.minecraft.core.component.DataComponents;
import org.bukkit.Material;
import org.bukkit.Particle;
import org.bukkit.Sound;
import org.bukkit.craftbukkit.inventory.CraftItemStack;
import org.bukkit.entity.Player;
import org.bukkit.event.EventHandler;
import org.bukkit.event.EventPriority;
import org.bukkit.event.Listener;
import org.bukkit.event.entity.EntityDamageEvent;
import org.bukkit.event.entity.PlayerDeathEvent;
import org.bukkit.event.player.PlayerInteractEvent;
import org.bukkit.scoreboard.Scoreboard;

final class ReactorGame implements Listener {
    private final Scoreboard board;
    private final FungusGame players;
    ReactorGame(Scoreboard board, FungusGame players) {
        this.board = board;
        this.players = players;
    }
    static boolean enabled(Scoreboard board) {
        return FungusGame.get(board,"mt.maps","#active") == 4
            && FungusGame.get(board,"mt.maps","#build") == 0
            && FungusGame.get(board,"mtg.match","#phase") == 1;
    }
    @EventHandler(priority=EventPriority.HIGHEST)
    public void use(PlayerInteractEvent event) {
        var item = event.getItem();
        if (!event.getAction().isRightClick() || item == null || item.getType()!=Material.ICE) return;
        var data = CraftItemStack.asNMSCopy(item).get(DataComponents.CUSTOM_DATA);
        if (data == null || !data.copyTag().getBoolean("mtr_shield")) return;
        event.setCancelled(true);
        Player p = event.getPlayer();
        if (!enabled(board) || !players.active(p) || p.hasCooldown(Material.ICE) || event.getHand()==null) return;
        item.subtract();
        p.getInventory().setItem(event.getHand(),item);
        p.setCooldown(Material.ICE,80);
        p.getWorld().spawnParticle(Particle.SNOWFLAKE,p.getLocation().add(0,1,0),45,.45,.7,.45,.025);
        p.playSound(p.getLocation(),Sound.BLOCK_GLASS_PLACE,1f,.65f);
        p.sendActionBar(ShopText.phrase("寒冰护盾 · 4 秒").color(net.kyori.adventure.text.format.NamedTextColor.AQUA));
    }
    @EventHandler public void death(PlayerDeathEvent event) {
        if (enabled(board)) event.getEntity().setCooldown(Material.ICE,0);
    }
    @EventHandler(priority=EventPriority.HIGHEST,ignoreCancelled=true)
    public void heat(EntityDamageEvent event) {
        if (!(event.getEntity() instanceof Player p)) return;
        boolean floor = event.getCause()==EntityDamageEvent.DamageCause.HOT_FLOOR;
        if (!floor && !event.getDamageSource().getDamageType().getKey().toString().equals("mtgame:molten")) return;
        if (!enabled(board) || !players.active(p)) return;
        var l=p.getLocation();
        // The central floor is sampled by the reactor clock. Suppress its vanilla second hit.
        if (p.hasCooldown(Material.ICE) || (floor && l.getX()>=44 && l.getX()<84 && l.getZ()>=44 && l.getZ()<84))
            event.setCancelled(true);
    }
}
