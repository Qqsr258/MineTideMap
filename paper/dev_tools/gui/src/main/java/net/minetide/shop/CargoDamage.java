package net.minetide.shop;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import net.minecraft.core.component.DataComponents;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.Items;
import net.minecraft.world.item.component.CustomData;
import org.bukkit.NamespacedKey;
import org.bukkit.craftbukkit.entity.CraftPlayer;
import org.bukkit.craftbukkit.inventory.CraftItemStack;
import org.bukkit.entity.Player;
import org.bukkit.event.EventHandler;
import org.bukkit.event.EventPriority;
import org.bukkit.event.Listener;
import org.bukkit.event.entity.EntityDamageEvent;
import org.bukkit.event.entity.PlayerDeathEvent;
import org.bukkit.event.player.PlayerAdvancementDoneEvent;
import org.bukkit.event.player.PlayerDropItemEvent;
import org.bukkit.event.player.PlayerQuitEvent;
import org.bukkit.persistence.PersistentDataContainer;
import org.bukkit.persistence.PersistentDataType;

/** Follows the exact emerald units carried at each nonfatal low-health injury. */
final class CargoDamage implements Listener {
    private static final String STAMP = "mtach_cargo";
    private static final NamespacedKey LIFE = key("cargo_life");
    private static final NamespacedKey ROUND = key("cargo_round");
    private static final NamespacedKey GROUP = key("cargo_group");
    private static final NamespacedKey PAID = key("cargo_paid");

    private final Map<UUID, Double> preHit = new HashMap<>();
    private final Map<UUID, Map<Integer, Integer>> preBank = new HashMap<>();

    private static NamespacedKey key(String path) {
        return new NamespacedKey("minetide", path);
    }

    @EventHandler(priority = EventPriority.MONITOR, ignoreCancelled = true)
    public void onDamage(EntityDamageEvent event) {
        if (!(event.getEntity() instanceof Player player)) return;
        UUID id = player.getUniqueId();
        preHit.remove(id);
        if (!player.getScoreboardTags().contains("mtg.kitted")) return;
        double health = player.getHealth();
        double damage = event.getFinalDamage();
        if (damage > 0 && damage < health) preHit.put(id, health);
    }

    @EventHandler
    public void onAdvancement(PlayerAdvancementDoneEvent event) {
        var signal = event.getAdvancement().getKey();
        if (!signal.getNamespace().equals("mtach")) return;
        Player player = event.getPlayer();
        switch (signal.getKey()) {
            case "cargo/mark" -> {
                Double old = preHit.remove(player.getUniqueId());
                double health = player.getHealth();
                if (old != null && health > 0 && health <= 4 && health < old) mark(player);
            }
            case "cargo/bank_before" -> preBank.put(player.getUniqueId(), quantities(player));
            case "cargo/bank_after" -> settle(player);
        }
    }

    @EventHandler
    public void onDeath(PlayerDeathEvent event) {
        event.getEntity().getPersistentDataContainer().remove(LIFE);
        clearTransient(event.getEntity());
    }

    @EventHandler
    public void onLogout(PlayerQuitEvent event) {
        clearTransient(event.getPlayer());
    }

    private void clearTransient(Player player) {
        preHit.remove(player.getUniqueId());
        preBank.remove(player.getUniqueId());
    }

    @EventHandler(priority = EventPriority.MONITOR, ignoreCancelled = true)
    public void onDrop(PlayerDropItemEvent event) {
        var dropped = event.getItemDrop();
        ItemStack stack = CraftItemStack.asNMSCopy(dropped.getItemStack());
        if (!stack.is(Items.EMERALD) || !custom(stack).contains(STAMP)) return;
        CustomData.update(DataComponents.CUSTOM_DATA, stack, data -> data.remove(STAMP));
        dropped.setItemStack(CraftItemStack.asBukkitCopy(stack));
    }

    private static CustomData custom(ItemStack stack) {
        return stack.getOrDefault(DataComponents.CUSTOM_DATA, CustomData.EMPTY);
    }

    private static boolean bankable(ItemStack stack) {
        if (!stack.is(Items.EMERALD) || stack.has(DataComponents.CUSTOM_NAME)) return false;
        if (!stack.has(DataComponents.CUSTOM_DATA)) return true;
        CompoundTag data = custom(stack).copyTag();
        return data.contains("mtach_miner", 10) || data.contains("mtach_delivery", 10) || data.contains(STAMP, 10);
    }

    private static int round(Player player) {
        var board = player.getServer().getScoreboardManager().getMainScoreboard();
        return board.getObjective("mtg.round").getScore(player.getName()).getScore();
    }

    private static String currentLife(Player player) {
        var data = player.getPersistentDataContainer();
        if (data.getOrDefault(ROUND, PersistentDataType.INTEGER, -1) != round(player)) return null;
        return data.get(LIFE, PersistentDataType.STRING);
    }

    private static String ensureLife(Player player) {
        String life = currentLife(player);
        if (life != null) return life;
        life = UUID.randomUUID().toString();
        var data = player.getPersistentDataContainer();
        data.set(LIFE, PersistentDataType.STRING, life);
        data.set(ROUND, PersistentDataType.INTEGER, round(player));
        data.set(GROUP, PersistentDataType.INTEGER, 0);
        data.remove(PAID);
        return life;
    }

    private static int[] groups(ItemStack stack, String life) {
        CompoundTag stamp = custom(stack).copyTag().getCompound(STAMP);
        return life.equals(stamp.getString("life")) ? stamp.getIntArray("groups") : new int[0];
    }

    private static List<ItemStack> currency(Player player) {
        var handle = ((CraftPlayer) player).getHandle();
        List<ItemStack> result = new ArrayList<>();
        for (net.minecraft.world.Container inventory : List.of(handle.getInventory(), handle.inventoryMenu.getCraftSlots())) {
            for (int i = 0; i < inventory.getContainerSize(); i++) {
                ItemStack stack = inventory.getItem(i);
                if (bankable(stack)) result.add(stack);
            }
        }
        ItemStack cursor = handle.containerMenu.getCarried();
        if (bankable(cursor)) result.add(cursor);
        return result;
    }

    private static void mark(Player player) {
        List<ItemStack> carried = currency(player);
        if (carried.stream().mapToInt(ItemStack::getCount).sum() < 3) return;
        String life = ensureLife(player);
        var data = player.getPersistentDataContainer();
        int previous = data.getOrDefault(GROUP, PersistentDataType.INTEGER, 0);
        if (previous > 0 && carried.stream().allMatch(stack ->
                Arrays.stream(groups(stack, life)).anyMatch(group -> group == previous))) return;
        int next = previous + 1;
        data.set(GROUP, PersistentDataType.INTEGER, next);
        PersistentDataContainer paid = data.get(PAID, PersistentDataType.TAG_CONTAINER);
        for (ItemStack stack : carried) {
            // A new injury covers every still-carried unit. Only previously part-paid
            // groups can yield a distinct win from these units on a later deposit.
            int[] old = Arrays.stream(groups(stack, life))
                    .filter(id -> paid != null && paid.has(key("group_" + id), PersistentDataType.INTEGER)).toArray();
            int[] memberships = Arrays.copyOf(old, old.length + 1);
            memberships[old.length] = next;
            CompoundTag stamp = new CompoundTag();
            stamp.putString("life", life);
            stamp.putIntArray("groups", memberships);
            CustomData.update(DataComponents.CUSTOM_DATA, stack, tag -> tag.put(STAMP, stamp));
        }
        ((CraftPlayer) player).getHandle().getInventory().setChanged();
    }

    private static Map<Integer,Integer> quantities(Player player) {
        Map<Integer,Integer> counts = new HashMap<>();
        String life = currentLife(player);
        if (life == null) return counts;
        for (ItemStack stack : currency(player)) {
            for (int group : groups(stack, life)) counts.merge(group, stack.getCount(), Integer::sum);
        }
        return counts;
    }

    private void settle(Player player) {
        Map<Integer,Integer> before = preBank.remove(player.getUniqueId());
        if (before == null || before.isEmpty()) return;
        Map<Integer,Integer> after = quantities(player);
        var data = player.getPersistentDataContainer();
        var paid = data.getOrDefault(PAID, PersistentDataType.TAG_CONTAINER,
                data.getAdapterContext().newPersistentDataContainer());
        for (var entry : before.entrySet()) {
            int removed = entry.getValue() - after.getOrDefault(entry.getKey(), 0);
            if (removed <= 0) continue;
            NamespacedKey group = key("group_" + entry.getKey());
            int total = removed + paid.getOrDefault(group, PersistentDataType.INTEGER, 0);
            if (total >= 3) {
                AchievementTiers.signal(player,"precious_cargo");
                data.remove(PAID);
                return;
            }
            paid.set(group, PersistentDataType.INTEGER, total);
        }
        data.set(PAID, PersistentDataType.TAG_CONTAINER, paid);
    }
}
