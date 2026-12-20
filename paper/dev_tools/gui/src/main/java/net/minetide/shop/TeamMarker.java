package net.minetide.shop;

import org.bukkit.GameMode;
import org.bukkit.Material;
import org.bukkit.NamespacedKey;
import org.bukkit.Tag;
import org.bukkit.block.Sign;
import org.bukkit.entity.Allay;
import org.bukkit.entity.ArmorStand;
import org.bukkit.entity.Cat;
import org.bukkit.entity.HumanEntity;
import org.bukkit.entity.ItemFrame;
import org.bukkit.entity.Player;
import org.bukkit.entity.Sheep;
import org.bukkit.entity.Wolf;
import org.bukkit.event.EventHandler;
import org.bukkit.event.EventPriority;
import org.bukkit.event.Listener;
import org.bukkit.event.block.Action;
import org.bukkit.event.inventory.InventoryAction;
import org.bukkit.event.inventory.InventoryClickEvent;
import org.bukkit.event.inventory.InventoryDragEvent;
import org.bukkit.event.player.PlayerArmorStandManipulateEvent;
import org.bukkit.event.player.PlayerDropItemEvent;
import org.bukkit.event.player.PlayerInteractAtEntityEvent;
import org.bukkit.event.player.PlayerInteractEntityEvent;
import org.bukkit.event.player.PlayerInteractEvent;
import org.bukkit.event.player.PlayerSwapHandItemsEvent;
import org.bukkit.inventory.ItemStack;
import org.bukkit.persistence.PersistentDataType;

/** Keep the datapack's team dye in hotbar slot nine during inventory transactions. */
final class TeamMarker implements Listener {
    private static final NamespacedKey MARKER = new NamespacedKey("minetideshop", "team_marker");
    private static final int SLOT = 8;

    private final StationHotbar hotbar;
    TeamMarker(StationHotbar hotbar){this.hotbar=hotbar;}
    static boolean marker(ItemStack item) {
        return item != null && !item.getType().isAir()
                && item.getPersistentDataContainer().has(MARKER, PersistentDataType.BYTE);
    }

    private static boolean reserved(HumanEntity player) {
        var tags = player.getScoreboardTags();
        return tags.contains("mtg.kitted") || tags.contains("mtg.lobby_marker");
    }

    @EventHandler(priority = EventPriority.HIGH, ignoreCancelled = true)
    public void onClick(InventoryClickEvent event) {
        var player = event.getWhoClicked();
        if (!reserved(player)) return;
        if (marker(event.getCurrentItem()) || marker(event.getCursor()) || event.getHotbarButton() == SLOT
                || player.getInventory().equals(event.getClickedInventory()) && event.getSlot() == SLOT) {
            event.setCancelled(true);
            if (player instanceof Player p && player.getInventory().equals(event.getClickedInventory())
                    && event.getSlot() == SLOT && marker(event.getCurrentItem())
                    && (event.getAction() == InventoryAction.DROP_ONE_SLOT || event.getAction() == InventoryAction.DROP_ALL_SLOT)) {
                hotbar.drop(p);
            }
        }
    }

    @EventHandler(priority = EventPriority.HIGH, ignoreCancelled = true)
    public void onDrag(InventoryDragEvent event) {
        var player = event.getWhoClicked();
        if (!reserved(player)) return;
        var view = event.getView();
        if (marker(event.getOldCursor()) || event.getRawSlots().stream().anyMatch(raw ->
                view.convertSlot(raw) == SLOT && player.getInventory().equals(view.getInventory(raw)))) {
            event.setCancelled(true);
        }
    }

    @EventHandler(priority = EventPriority.HIGH, ignoreCancelled = true)
    public void onDrop(PlayerDropItemEvent event) {
        if (!marker(event.getItemDrop().getItemStack())) return;
        event.setCancelled(true);
        Player player = event.getPlayer();
        if (reserved(player) && player.getInventory().getHeldItemSlot() == SLOT) hotbar.drop(player);
    }

    @EventHandler(priority = EventPriority.HIGH, ignoreCancelled = true)
    public void onSwap(PlayerSwapHandItemsEvent event) {
        if (marker(event.getMainHandItem()) || marker(event.getOffHandItem())) event.setCancelled(true);
    }

    @EventHandler(priority = EventPriority.HIGH)
    public void onUse(PlayerInteractEvent event) {
        if (event.getAction() != Action.RIGHT_CLICK_BLOCK || !marker(event.getItem())) return;
        var block = event.getClickedBlock();
        if (block == null) return;
        var mode = event.getPlayer().getGameMode();
        if (block.getType() == Material.DECORATED_POT
                || (mode == GameMode.SURVIVAL || mode == GameMode.CREATIVE)
                && Tag.ALL_SIGNS.isTagged(block.getType()) && block.getState() instanceof Sign sign && !sign.isWaxed()) {
            event.setCancelled(true);
        }
    }

    private static void protectEntity(PlayerInteractEntityEvent event) {
        var target = event.getRightClicked();
        if ((target instanceof Sheep || target instanceof Wolf || target instanceof Cat
                || target instanceof ItemFrame || target instanceof ArmorStand || target instanceof Allay)
                && marker(event.getPlayer().getInventory().getItem(event.getHand()))) {
            event.setCancelled(true);
        }
    }

    @EventHandler(priority = EventPriority.HIGH, ignoreCancelled = true)
    public void onEntity(PlayerInteractEntityEvent event) { protectEntity(event); }

    @EventHandler(priority = EventPriority.HIGH, ignoreCancelled = true)
    public void onEntityAt(PlayerInteractAtEntityEvent event) { protectEntity(event); }

    @EventHandler(priority = EventPriority.HIGH, ignoreCancelled = true)
    public void onStand(PlayerArmorStandManipulateEvent event) { protectEntity(event); }
}
