package net.minetide.shop;

import io.papermc.paper.event.player.PrePlayerAttackEntityEvent;
import net.minecraft.world.inventory.CraftingMenu;
import net.minecraft.world.inventory.InventoryMenu;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.Items;
import org.bukkit.GameMode;
import org.bukkit.Material;
import org.bukkit.NamespacedKey;
import org.bukkit.attribute.Attribute;
import org.bukkit.attribute.AttributeModifier;
import org.bukkit.craftbukkit.entity.CraftPlayer;
import org.bukkit.entity.Player;
import org.bukkit.event.EventHandler;
import org.bukkit.event.EventPriority;
import org.bukkit.event.Listener;
import org.bukkit.event.inventory.CraftItemEvent;
import org.bukkit.event.inventory.PrepareItemCraftEvent;
import org.bukkit.persistence.PersistentDataType;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.potion.PotionEffectType;
import org.bukkit.scoreboard.Scoreboard;

final class BurdenRules implements Listener {
    private static final NamespacedKey STICK = NamespacedKey.fromString("minetidespeedstick:speed_stick");
    private final NamespacedKey correction;
    private final Scoreboard board;

    BurdenRules(JavaPlugin plugin, Scoreboard board) {
        this.board = board;
        correction = new NamespacedKey(plugin, "stick_hit");
        plugin.getServer().getPluginManager().registerEvents(this, plugin);
        plugin.getServer().getScheduler().runTaskTimer(plugin, this::tick, 1L, 1L);
    }

    private boolean playing(Player p) {
        var tags = p.getScoreboardTags();
        return tags.contains("mtg.kitted") && tags.contains("mtg.play") && !tags.contains("mtg.down")
            && !p.isDead() && p.getGameMode() != GameMode.SPECTATOR;
    }

    private boolean inMatch() {
        return FungusGame.get(board, "mtg.match", "#phase") == 1;
    }

    @EventHandler(priority = EventPriority.HIGHEST, ignoreCancelled = true)
    public void stickHit(PrePlayerAttackEntityEvent event) {
        Player p = event.getPlayer();
        if (!event.willAttack() || !p.hasPotionEffect(PotionEffectType.WEAKNESS)) return;
        var hand = p.getInventory().getItemInMainHand();
        if (hand.getType() != Material.STICK || !playing(p) || !inMatch()
            || hand.getPersistentDataContainer().getOrDefault(STICK, PersistentDataType.BYTE, (byte)0) != 1) return;
        var damage = p.getAttribute(Attribute.ATTACK_DAMAGE);
        if (damage == null || damage.getValue() > 0 || damage.getModifier(correction) != null) return;

        // Vanilla skips the entire attack at zero. Replay only this swing with the
        // stick's normal one point, retaining vanilla cooldown, armour and knockback.
        var weakness = p.getPotionEffect(PotionEffectType.WEAKNESS);
        var strength = p.getPotionEffect(PotionEffectType.STRENGTH);
        double offset = 4 * (weakness.getAmplifier() + 1) - (strength == null ? 0 : 3 * (strength.getAmplifier() + 1));
        var temporary = new AttributeModifier(correction, offset, AttributeModifier.Operation.ADD_NUMBER);
        event.setCancelled(true);
        damage.addTransientModifier(temporary);
        try {
            p.attack(event.getAttacked());
        } finally {
            damage.removeModifier(temporary);
        }
    }

    private boolean blocked(Material result) {
        return switch (result) {
            case IRON_BLOCK, GOLD_BLOCK, DIAMOND_BLOCK, EMERALD_BLOCK, IRON_NUGGET, GOLD_NUGGET -> true;
            default -> false;
        };
    }

    @EventHandler(priority = EventPriority.HIGHEST)
    public void preview(PrepareItemCraftEvent event) {
        var result = event.getInventory().getResult();
        if (result != null && blocked(result.getType()) && event.getView().getPlayer() instanceof Player p
            && playing(p) && inMatch()) event.getInventory().setResult(null);
    }

    @EventHandler(priority = EventPriority.HIGHEST, ignoreCancelled = true)
    public void craft(CraftItemEvent event) {
        if (blocked(event.getRecipe().getResult().getType()) && event.getWhoClicked() instanceof Player p
            && playing(p) && inMatch()) event.setCancelled(true);
    }

    // Only supplement the slots absent from the datapack's hotbar/storage/offhand scan.
    private static final String[] OBJECTIVES = {"mtg.tmp_iron", "mtg.tmp_gold", "mtg.tmp_gem", "mtg.tmp_emerald"};
    private final int[] extra = new int[OBJECTIVES.length];

    private void count(ItemStack stack) {
        if (stack.isEmpty()) return;
        if (stack.is(Items.IRON_INGOT)) extra[0] += stack.getCount();
        else if (stack.is(Items.GOLD_INGOT)) extra[1] += stack.getCount();
        else if (stack.is(Items.DIAMOND)) extra[2] += stack.getCount();
        else if (stack.is(Items.EMERALD)) extra[3] += stack.getCount();
    }

    private void tick() {
        if (!inMatch()) return;
        for (Player p : org.bukkit.Bukkit.getOnlinePlayers()) {
            if (!playing(p)) continue;
            java.util.Arrays.fill(extra, 0);
            var menu = ((CraftPlayer)p).getHandle().containerMenu;
            count(menu.getCarried());
            // Slots 1..4 / 1..9 are inputs. Slot zero is a preview, never cargo.
            int inputs = menu instanceof InventoryMenu ? 4 : menu instanceof CraftingMenu ? 9 : 0;
            for (int i = 1; i <= inputs; i++) count(menu.getSlot(i).getItem());
            for (int i = 0; i < extra.length; i++) {
                var objective = board.getObjective(OBJECTIVES[i]);
                if (objective == null) continue;
                var score = objective.getScore(p.getName());
                if (score.getScore() != extra[i]) score.setScore(extra[i]);
            }
        }
    }
}
