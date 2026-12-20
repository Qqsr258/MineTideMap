package net.minetide.shop;

import java.util.List;
import net.kyori.adventure.text.Component;
import net.kyori.adventure.text.format.NamedTextColor;
import net.kyori.adventure.text.format.TextDecoration;
import org.bukkit.*;
import org.bukkit.block.Barrel;
import org.bukkit.entity.Player;
import org.bukkit.event.*;
import org.bukkit.event.inventory.*;
import org.bukkit.inventory.Inventory;
import org.bukkit.inventory.ItemStack;
import org.bukkit.inventory.meta.Damageable;
import org.bukkit.persistence.PersistentDataType;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.scheduler.BukkitTask;

/** The barrel under the station sign is a shared exhibit. Only the scrap can be lifted. */
final class StationStash implements Listener {
    private static final int SLOT=13;
    private final JavaPlugin plugin;
    private final StationHub hub;
    private final Location site;
    private final NamespacedKey token;
    private Player holder;
    private BukkitTask timer;

    StationStash(JavaPlugin plugin,StationHub hub){
        this.plugin=plugin;
        this.hub=hub;
        site=new Location(Bukkit.getWorlds().getFirst(),63,149,19);
        token=new NamespacedKey(plugin,"boss_stash");
        Bukkit.getPluginManager().registerEvents(this,plugin);
        Bukkit.getScheduler().runTaskLater(plugin,this::stock,16);
    }
    private boolean target(Inventory inventory){
        return inventory.getType()==InventoryType.BARREL && site.equals(inventory.getLocation());
    }
    private boolean scrap(ItemStack item){
        return item!=null && item.getType()==Material.NETHERITE_SCRAP
            && item.getPersistentDataContainer().has(token,PersistentDataType.BYTE);
    }
    private void stock(){
        if(hub.setting("room")!=2 || !(site.getBlock().getState() instanceof Barrel barrel))return;
        var inv=barrel.getInventory();
        if(!inv.isEmpty() && !scrap(inv.getItem(SLOT))){
            plugin.getLogger().warning("Station stash already contains foreign items, keeping them intact");
            return;
        }
        var money=new ItemStack(Material.NETHERITE_SCRAP);
        money.editMeta(m->{
            m.getPersistentDataContainer().set(token,PersistentDataType.BYTE,(byte)1);
            m.displayName(Component.translatable("minetide.stash.name","老板的私房钱")
                .color(NamedTextColor.GOLD).decoration(TextDecoration.ITALIC,false));
            m.lore(List.of(Component.translatable("minetide.stash.note","账本上可没这一笔。").color(NamedTextColor.GRAY)));
        });
        inv.setItem(SLOT,money);
        var pick=new ItemStack(Material.WOODEN_PICKAXE);
        pick.editMeta(Damageable.class,m->m.setDamage(Material.WOODEN_PICKAXE.getMaxDurability()-1));
        inv.setItem(1,new ItemStack(Material.COBWEB));
        inv.setItem(5,new ItemStack(Material.STRING,2));
        inv.setItem(8,new ItemStack(Material.ROTTEN_FLESH));
        inv.setItem(11,pick);
        inv.setItem(16,new ItemStack(Material.FLINT));
        inv.setItem(18,new ItemStack(Material.DEAD_BUSH));
        inv.setItem(21,new ItemStack(Material.ROTTEN_FLESH,3));
        inv.setItem(24,new ItemStack(Material.STICK));
        inv.setItem(26,new ItemStack(Material.COBWEB));
    }
    @EventHandler(priority=EventPriority.HIGHEST)
    public void click(InventoryClickEvent e){
        var inv=e.getView().getTopInventory();
        if(!target(inv))return;
        e.setCancelled(true);
        if(e.getRawSlot()!=SLOT||!scrap(e.getCurrentItem())||holder!=null||!e.getCursor().isEmpty())return;
        if(!e.isLeftClick()&&!e.isRightClick())return;
        if(!(e.getWhoClicked() instanceof Player p))return;
        Bukkit.getScheduler().runTask(plugin,()->{
            if(holder!=null||!p.isOnline()||!target(p.getOpenInventory().getTopInventory())
                    ||!p.getItemOnCursor().isEmpty()||!scrap(inv.getItem(SLOT))||hub.setting("phase")!=0)return;
            var item=inv.getItem(SLOT).clone();
            holder=p;
            timer=Bukkit.getScheduler().runTaskLater(plugin,this::close,9);
            inv.setItem(SLOT,null);
            p.setItemOnCursor(item);
            p.playSound(p.getLocation(),Sound.ENTITY_ITEM_PICKUP,.7f,.8f);
            AchievementTiers.signal(p,"boss_stash");
        });
    }
    @EventHandler public void drag(InventoryDragEvent e){
        if(target(e.getView().getTopInventory()))e.setCancelled(true);
    }
    @EventHandler public void transfer(InventoryMoveItemEvent e){
        if(target(e.getSource())||target(e.getDestination()))e.setCancelled(true);
    }
    @EventHandler public void leave(InventoryCloseEvent e){
        if(holder==e.getPlayer()&&target(e.getInventory()))close();
    }
    void close(){
        if(holder==null)return;
        timer.cancel();
        var item=holder.getItemOnCursor();
        if(scrap(item)){
            holder.setItemOnCursor(null);
            if(site.getBlock().getState() instanceof Barrel barrel)
                barrel.getInventory().setItem(SLOT,item);
            holder.playSound(holder.getLocation(),Sound.BLOCK_BARREL_CLOSE,.4f,1.3f);
        }
        holder=null;
    }
}
