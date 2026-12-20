package net.minetide.shop;

import java.util.*;
import org.bukkit.*;
import org.bukkit.entity.*;
import org.bukkit.event.*;
import org.bukkit.event.inventory.*;
import org.bukkit.event.player.*;
import org.bukkit.inventory.*;
import org.bukkit.inventory.meta.BookMeta;
import org.bukkit.persistence.PersistentDataType;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.potion.*;
import org.bukkit.scoreboard.Scoreboard;
import net.kyori.adventure.text.Component;
import net.kyori.adventure.text.format.TextDecoration;
import static net.kyori.adventure.text.format.NamedTextColor.*;

/** The absence of mtg.unready is the default. The match function enforces the same rule. */
final class StationHotbar implements Listener {
    private final JavaPlugin plugin;
    private final StationHub hub;
    private final World world;
    private final Scoreboard board;
    private final NamespacedKey key;
    private final Map<UUID,Integer> clicks=new HashMap<>();
    private final Set<UUID> boosted=new HashSet<>();
    private static final String OFF="mtg.unready";
    private static final String[] EN={"—","Classic Mine","Frozen Mine","Random","Fungal Depths","Molten Core","Maglev","Collider"};
    StationHotbar(JavaPlugin plugin,StationHub hub,Scoreboard board){
        this.plugin=plugin;this.hub=hub;this.board=board;
        world=Bukkit.getWorlds().getFirst();
        key=new NamespacedKey(plugin,"lobby_tool");
        Bukkit.getPluginManager().registerEvents(this,plugin);
        Bukkit.getScheduler().runTaskTimer(plugin,this::update,2,4);
        Bukkit.getScheduler().runTaskLater(plugin,this::panels,12);
    }
    private void panels(){
        if(hub.setting("room")!=2||hub.setting("hubui")==1)return;
        for(int x=0;x<=6;x++)for(int z=0;z<=2;z++)world.getChunkAt(x,z);
        if(world.getEntitiesByClass(TextDisplay.class).stream().noneMatch(d->d.getScoreboardTags().contains("mtg.rank_wins")))return;
        Bukkit.dispatchCommand(Bukkit.getConsoleSender(),"minecraft:function hub:panels");
    }
    private boolean lobby(Player p){
        return hub.here(p)&&!p.getScoreboardTags().contains("mtg.duel")&&!p.getScoreboardTags().contains("mtg.preparing");
    }
    private boolean selected(Player p){
        var tags=p.getScoreboardTags();
        if(!tags.contains("mtg.member")||!tags.contains("mtg.play")||tags.contains("mtg.watch"))return false;
        var team=board.getEntryTeam(p.getName());
        return team!=null&&(team.getName().equals("mt_north")||team.getName().equals("mt_east"));
    }
    private static boolean cn(Player p){return p.locale().getLanguage().equals("zh");}
    private boolean tool(ItemStack item){
        return item!=null&&!item.getType().isAir()&&item.getPersistentDataContainer().has(key,PersistentDataType.STRING);
    }
    private void slot(Player p,int index,boolean give){
        var bag=p.getInventory();
        var item=bag.getItem(index);
        String name=index==1?(cn(p)?"快捷传送":"Fast Travel"):(cn(p)?"探索笔记":"Explorer's Notes");
        if(tool(item)){
            if(!give){bag.setItem(index,null);return;}
            if(name.equals(item.getPersistentDataContainer().get(key,PersistentDataType.STRING)))return;
        }else{
            if(!give)return;
            if(item!=null&&!item.getType().isAir()){
                int spare=bag.firstEmpty();
                if(spare<0)return;
                bag.setItem(spare,item);
            }
        }
        var result=new ItemStack(index==1?Material.ENDER_EYE:Material.WRITTEN_BOOK);
        result.editMeta(m->{
            m.getPersistentDataContainer().set(key,PersistentDataType.STRING,name);
            m.displayName(Component.text(name,index==1?AQUA:GOLD).decoration(TextDecoration.ITALIC,false));
            if(m instanceof BookMeta book){
                book.setTitle(name);book.setAuthor("MineTide");
                book.addPages(Component.text(StationHub.diaryTitle(p)));
            }
        });
        bag.setItem(index,result);
    }
    private void dye(Player p){
        var item=p.getInventory().getItem(8);
        if(!TeamMarker.marker(item))return;
        boolean ready=!p.getScoreboardTags().contains(OFF);
        var meta=item.getItemMeta();
        if(meta.hasEnchantmentGlintOverride()&&meta.getEnchantmentGlintOverride()==ready)return;
        meta.setEnchantmentGlintOverride(ready);
        meta.lore(List.of(Component.text(cn(p)?(ready?"右键取消准备":"右键准备"):(ready?"Right click to unready":"Right click to ready"),ready?GREEN:YELLOW),
                Component.text(cn(p)?"丢出以离队观战":"Drop to spectate",GRAY)));
        item.setItemMeta(meta);
        p.getInventory().setItem(8,item);
    }
    private void speed(Player p,boolean active){
        var eff=p.getPotionEffect(PotionEffectType.SPEED);
        if(active){
            if(eff==null||eff.getAmplifier()<2||(eff.getAmplifier()==2&&!eff.isInfinite()&&eff.getDuration()<20)){
                p.addPotionEffect(new PotionEffect(PotionEffectType.SPEED,40,2,false,false,false));
                boosted.add(p.getUniqueId());
            }
        }else if(boosted.remove(p.getUniqueId())&&eff!=null&&eff.getAmplifier()==2&&!eff.isInfinite()&&eff.getDuration()<=40)
            p.removePotionEffect(PotionEffectType.SPEED);
    }
    private void update(){
        if(world.getPlayers().isEmpty())return;
        int phase=hub.setting("phase"),n=0,ready=0;
        int choice=FungusGame.get(board,"mt.maps",phase==0?"#choice":"#active");
        if(phase!=0&&choice>=3)choice++;
        choice=Math.clamp(choice,0,7);
        for(Player p:world.getPlayers())if(selected(p)){
            n++;
            if(!p.getScoreboardTags().contains(OFF))ready++;
        }
        for(Player p:world.getPlayers()){
            boolean here=lobby(p);
            if(!here&&!boosted.contains(p.getUniqueId())&&!tool(p.getInventory().getItem(1))&&!tool(p.getInventory().getItem(2)))continue;
            boolean use=here&&phase!=3;
            speed(p,use);
            slot(p,1,use);slot(p,2,use);
            if(!use||phase!=0)continue;
            if(selected(p))dye(p);
            if(Bukkit.getCurrentTick()%16<4){
                boolean zh=cn(p);int limit=hub.setting("limit");
                String map=(zh?StationHub.MAPS:EN)[choice];
                var message=Component.text((zh?"本局 ":"Match ")+(limit==0?"∞":limit+(zh?" 分":" min"))+"  ◆ "+hub.setting("goal"),GOLD)
                    .append(Component.text("   "+map+"   ",AQUA))
                    .append(Component.text(ready+"/"+n+(zh?" 已准备":" ready"),ready==n&&n>0?GREEN:YELLOW));
                if(p.getScoreboardTags().contains(OFF)&&selected(p))message=message.append(Component.text(zh?"  未准备":"  Not ready",RED));
                p.sendActionBar(hub.withTitle(p,message));
            }
        }
    }
    void drop(Player p){
        if(p.getScoreboardTags().contains("mtg.kitted")){p.performCommand("surrender");return;}
        if(!lobby(p)||hub.setting("phase")!=0||!selected(p))return;
        Bukkit.getScheduler().runTask(plugin,()->{
            if(lobby(p)&&hub.setting("phase")==0&&selected(p)){
                hub.run(p,"mtgame:lobby/watch");
                // A cancelled drop restores the predicted slot on the client. Send the
                // post-release inventory, including whatever slot nine held before joining.
                p.updateInventory();
            }
        });
    }
    @EventHandler(priority=EventPriority.LOWEST) public void use(PlayerInteractEvent e){
        if(e.getHand()!=EquipmentSlot.HAND||!e.getAction().isRightClick())return;
        Player p=e.getPlayer();
        boolean dye=TeamMarker.marker(e.getItem());
        if(!tool(e.getItem())&&!(dye&&lobby(p)))return;
        e.setCancelled(true);
        if(!lobby(p)||hub.setting("phase")==3)return;
        int tick=Bukkit.getCurrentTick();
        if(tick-clicks.getOrDefault(p.getUniqueId(),tick-10)<4)return;
        clicks.put(p.getUniqueId(),tick);
        if(dye){
            if(!selected(p)||hub.setting("phase")!=0)return;
            if(!p.removeScoreboardTag(OFF))p.addScoreboardTag(OFF);
            dye(p);
            p.playSound(p.getLocation(),Sound.UI_BUTTON_CLICK,.7f,p.getScoreboardTags().contains(OFF)?.7f:1.3f);
        }else{
            String menu=e.getMaterial()==Material.ENDER_EYE?"navigate":"home";
            Bukkit.getScheduler().runTask(plugin,()->{if(lobby(p)&&hub.setting("phase")!=3)hub.open(p,menu);});
        }
    }
    @EventHandler public void dropTool(PlayerDropItemEvent e){if(tool(e.getItemDrop().getItemStack()))e.setCancelled(true);}
    @EventHandler public void swap(PlayerSwapHandItemsEvent e){if(tool(e.getMainHandItem())||tool(e.getOffHandItem()))e.setCancelled(true);}
    @EventHandler public void click(InventoryClickEvent e){
        if(tool(e.getCursor())||tool(e.getCurrentItem())||e.getHotbarButton()>=0&&tool(e.getWhoClicked().getInventory().getItem(e.getHotbarButton())))e.setCancelled(true);
    }
    @EventHandler public void drag(InventoryDragEvent e){if(tool(e.getOldCursor()))e.setCancelled(true);}
    @EventHandler public void quit(PlayerQuitEvent e){clicks.remove(e.getPlayer().getUniqueId());speed(e.getPlayer(),false);}
}

