package net.minetide.shop;

import java.util.List;
import net.kyori.adventure.text.Component;
import org.bukkit.Bukkit;
import org.bukkit.GameMode;
import org.bukkit.Location;
import org.bukkit.Material;
import org.bukkit.NamespacedKey;
import org.bukkit.World;
import org.bukkit.attribute.Attribute;
import org.bukkit.entity.Player;
import org.bukkit.event.EventHandler;
import org.bukkit.event.EventPriority;
import org.bukkit.event.Listener;
import org.bukkit.event.entity.EntityDamageByEntityEvent;
import org.bukkit.event.entity.EntityPickupItemEvent;
import org.bukkit.event.entity.PlayerDeathEvent;
import org.bukkit.event.inventory.InventoryClickEvent;
import org.bukkit.event.inventory.InventoryDragEvent;
import org.bukkit.event.player.PlayerDropItemEvent;
import org.bukkit.event.player.PlayerQuitEvent;
import org.bukkit.event.player.PlayerRespawnEvent;
import org.bukkit.event.player.PlayerSwapHandItemsEvent;
import org.bukkit.event.player.PlayerTeleportEvent;
import org.bukkit.inventory.ItemStack;
import org.bukkit.persistence.PersistentDataType;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.potion.PotionEffectType;
import org.bukkit.scoreboard.Scoreboard;

/** Free-for-all sword practice above the mine. The saved inventory travels with the player save. */
final class LobbyArena implements Listener {
    private static final String TAG = "mtg.duel";
    private final JavaPlugin plugin;
    private final NamespacedKey inventory;
    private final Scoreboard board;
    private final World world;
    private boolean friendlyFire;

    LobbyArena(JavaPlugin plugin, Scoreboard board) {
        this.plugin = plugin;
        this.board = board;
        world = plugin.getServer().getWorlds().getFirst();
        inventory = new NamespacedKey(plugin, "practice_inventory");
    }

    private Location lobby() { return new Location(world, 50.5, 140, 35.5, 180, 0); }

    private boolean inside(Location loc) {
        if(loc.getWorld()!=world||loc.getX()<1||loc.getX()>=100||loc.getZ()<65||loc.getZ()>=96||loc.getY()<140)return false;
        return loc.getY()<149 || (loc.getX()>=26&&loc.getX()<75&&loc.getZ()>=70&&loc.getZ()<91&&loc.getY()<162);
    }

    private boolean practicing(Player player) {
        return player.getPersistentDataContainer().has(inventory, PersistentDataType.BYTE_ARRAY);
    }

    void tick() {
        trainingTick();
        var match = board.getObjective("mtg.match");
        if (match == null) return;
        int phase = match.getScore("#phase").getScore();
        boolean active = false;
        for (Player p : world.getPlayers()) {
            if (p.isDead()) continue;
            var tags = p.getScoreboardTags();
            boolean training = practicing(p);
            if (!training && (!tags.contains("mtg.member") || tags.contains("mtg.kitted"))) continue;
            boolean allowed = p.getGameMode() == GameMode.ADVENTURE && tags.contains("mtg.member")
                    && !tags.contains("mtg.kitted") && (phase == 0 || (phase == 1
                    && !tags.contains("mtg.play") && !tags.contains("mtg.watch")));
            if (allowed && inside(p.getLocation())) {
                if (!training) enter(p);
                active = true;
            } else if (training) {
                leave(p);
                if (inside(p.getLocation())) p.teleport(lobby());
            }
        }
        // Selected teammates can duel in the lobby. Restore the match rule before countdown.
        setFriendlyFire(active && phase == 0);
    }

    private void setFriendlyFire(boolean enabled) {
        if (enabled == friendlyFire) return;
        for (String name : List.of("mt_north", "mt_east")) {
            var team = board.getTeam(name);
            if (team != null) team.setAllowFriendlyFire(enabled);
        }
        friendlyFire = enabled;
    }

    private static ItemStack gear(Material material) {
        ItemStack item = new ItemStack(material);
        item.editMeta(meta -> meta.setUnbreakable(true));
        return item;
    }

    private void refill(Player p) {
        p.setHealth(p.getAttribute(Attribute.MAX_HEALTH).getValue());
        p.setFoodLevel(20);
        p.setSaturation(5);
        p.setFireTicks(0);
        p.setFallDistance(0);
    }

    private void enter(Player p) {
        p.closeInventory();
        if (p.getScoreboardTags().contains("mtg.lobby_marker")) {
            Bukkit.dispatchCommand(Bukkit.getConsoleSender(), "minecraft:execute as " + p.getUniqueId()
                    + " at @s run function mtgame:marker/release");
            if (p.getScoreboardTags().contains("mtg.lobby_marker")) {
                p.teleport(lobby());
                return;
            }
        }
        var bag = p.getInventory();
        p.getPersistentDataContainer().set(inventory, PersistentDataType.BYTE_ARRAY,
                ItemStack.serializeItemsAsBytes(bag.getContents()));
        p.addScoreboardTag(TAG);
        bag.clear();
        bag.setHelmet(gear(Material.DIAMOND_HELMET));
        bag.setChestplate(gear(Material.DIAMOND_CHESTPLATE));
        bag.setLeggings(gear(Material.DIAMOND_LEGGINGS));
        bag.setBoots(gear(Material.DIAMOND_BOOTS));
        bag.setItem(0, gear(Material.DIAMOND_SWORD));
        bag.setItem(1, new ItemStack(Material.COOKED_BEEF, 8));
        bag.setHeldItemSlot(0);
        p.removePotionEffect(PotionEffectType.RESISTANCE);
        p.removePotionEffect(PotionEffectType.SATURATION);
        p.removePotionEffect(PotionEffectType.SPEED);
        p.removePotionEffect(PotionEffectType.INSTANT_HEALTH);
        refill(p);
        p.sendActionBar(Component.text(p.locale().getLanguage().equals("zh")
                ? "剑术竞技场 · 原路退出，死亡回大厅" : "Sword PvP · Walk back to leave. Respawn in the lobby."));
    }

    private void leave(Player p) {
        byte[] saved = p.getPersistentDataContainer().get(inventory, PersistentDataType.BYTE_ARRAY);
        if (saved == null) return;
        p.getInventory().setContents(ItemStack.deserializeItemsFromBytes(saved));
        p.getPersistentDataContainer().remove(inventory);
        p.removeScoreboardTag(TAG);
        recall.remove(p.getUniqueId());
        p.closeInventory();
        for(var effect:p.getActivePotionEffects())p.removePotionEffect(effect.getType());
        p.setAbsorptionAmount(0);
        if (!p.isDead()) refill(p);
    }

    @EventHandler(priority = EventPriority.HIGHEST, ignoreCancelled = true)
    public void onDamage(EntityDamageByEntityEvent event) {
        if (!(event.getEntity() instanceof Player victim))return;
        if(flights.contains(event.getDamager().getUniqueId())&&!practicing(victim)){event.setCancelled(true);return;}
        if(!(event.getDamageSource().getCausingEntity() instanceof Player attacker))return;
        if (practicing(attacker) || practicing(victim)) {
            if (!practicing(attacker) || !practicing(victim) || !inside(attacker.getLocation())
                    || !inside(victim.getLocation())) event.setCancelled(true);
        } else if (victim.getY()>=139 && !victim.getScoreboardTags().contains("mtg.kitted") && attacker.getScoreboardTags().contains("mtg.member")
                && victim.getScoreboardTags().contains("mtg.member")) event.setCancelled(true);
    }

    @EventHandler(priority = EventPriority.HIGHEST, ignoreCancelled = true)
    public void onDeath(PlayerDeathEvent event) {
        Player p = event.getPlayer();
        if (!practicing(p)) return;
        event.getDrops().clear();
        event.setKeepInventory(true);
        event.setKeepLevel(true);
        event.setDroppedExp(0);
        event.deathMessage(null);
        plugin.getServer().getScheduler().runTask(plugin, () -> {
            if (p.isOnline() && p.isDead() && practicing(p)) p.spigot().respawn();
        });
    }

    @EventHandler(priority = EventPriority.HIGHEST)
    public void onRespawn(PlayerRespawnEvent event) {
        if (practicing(event.getPlayer())) event.setRespawnLocation(lobby());
    }

    @EventHandler(priority = EventPriority.MONITOR, ignoreCancelled = true)
    public void onTeleport(PlayerTeleportEvent event) {
        Player p = event.getPlayer();
        if (practicing(p) && !p.isDead() && !inside(event.getTo())) leave(p);
    }

    @EventHandler public void onQuit(PlayerQuitEvent event) {
        Player p = event.getPlayer();
        if (practicing(p) && !p.isDead()) {
            leave(p);
            p.teleport(lobby());
        }
    }

    @EventHandler public void onDrop(PlayerDropItemEvent event) {
        if (practicing(event.getPlayer())) event.setCancelled(true);
    }
    @EventHandler public void onPickup(EntityPickupItemEvent event) {
        if (event.getEntity() instanceof Player p && practicing(p)) event.setCancelled(true);
    }
    @EventHandler public void onSwap(PlayerSwapHandItemsEvent event) {
        if (practicing(event.getPlayer())) event.setCancelled(true);
    }
    @EventHandler public void onClick(InventoryClickEvent event) {
        if (event.getWhoClicked() instanceof Player p && practicing(p)) event.setCancelled(true);
    }
    @EventHandler public void onDrag(InventoryDragEvent event) {
        if (event.getWhoClicked() instanceof Player p && practicing(p)) event.setCancelled(true);
    }

    private final java.util.Set<java.util.UUID> flights=new java.util.HashSet<>();
    private final java.util.Map<java.util.UUID,Location> recall=new java.util.HashMap<>();
    private boolean gateOpen;
    private long closeGate;

    private static ItemStack trial(Material m,int n,String label){
        var item=new ItemStack(m,n);
        item.editMeta(meta->{meta.setUnbreakable(true);meta.displayName(Component.text(label));});
        return item;
    }
    private static ItemStack arrow(boolean slow){
        var i=trial(Material.TIPPED_ARROW,slow?10:6,slow?"迟缓 II / Slowness":"伤害 II / Harming");
        i.editMeta(org.bukkit.inventory.meta.PotionMeta.class,m->m.addCustomEffect(new org.bukkit.potion.PotionEffect(
            slow?PotionEffectType.SLOWNESS:PotionEffectType.INSTANT_DAMAGE,slow?640:1,1),true));
        return i;
    }
    private static ItemStack gearAt(int i){
        return switch(i){
            case 10->gear(Material.DIAMOND_SWORD);
            case 11->gear(Material.STONE_AXE);
            case 12->{var bow=gear(Material.CROSSBOW);bow.addEnchantment(org.bukkit.enchantments.Enchantment.QUICK_CHARGE,1);yield bow;}
            case 13->{var rod=trial(Material.STICK,1,"击退棒 / Knockback");rod.addUnsafeEnchantment(org.bukkit.enchantments.Enchantment.KNOCKBACK,2);yield rod;}
            case 14->{var mace=gear(Material.MACE);mace.addUnsafeEnchantment(org.bukkit.enchantments.Enchantment.WIND_BURST,1);yield mace;}
            case 15->gear(Material.FISHING_ROD);
            case 16->new ItemStack(Material.WIND_CHARGE,16);
            case 20->new ItemStack(Material.ARROW,32);
            case 21->arrow(true);
            case 22->arrow(false);
            case 23->new ItemStack(Material.GOLDEN_APPLE,4);
            case 24->new ItemStack(Material.COOKED_BEEF,8);
            case 29->trial(Material.ENDER_EYE,8,"瞬移 / Blink");
            case 30->trial(Material.PAPER,4,"回城卷轴 / Recall");
            case 31->trial(Material.LEVER,8,"模拟闸门 / Gate");
            case 32->{var b=trial(Material.SPLASH_POTION,1,"逃脱药剂 / Escape");
                b.editMeta(org.bukkit.inventory.meta.PotionMeta.class,m->m.addCustomEffect(new org.bukkit.potion.PotionEffect(PotionEffectType.BLINDNESS,60,0),true));yield b;}
            case 49->trial(Material.BARRIER,1,"重置训练装备 / Reset kit");
            default->null;
        };
    }
    void catalog(org.bukkit.inventory.Inventory menu){
        for(int i=0;i<54;i++)menu.setItem(i,gearAt(i));
    }
    void take(Player p,int index){
        if(!practicing(p)||!inside(p.getLocation()))return;
        var i=gearAt(index);if(i==null)return;
        var bag=p.getInventory();
        if(index==49){
            bag.setStorageContents(new ItemStack[36]);
            bag.setItem(0,gear(Material.DIAMOND_SWORD));bag.setItem(1,new ItemStack(Material.COOKED_BEEF,8));
            refill(p);
        }else if(i.getType()==Material.ARROW||i.getType()==Material.TIPPED_ARROW)bag.setItem(8,i);
        else{
            int slot=bag.firstEmpty();
            bag.setItem(slot<0||slot>7?bag.getHeldItemSlot():slot,i);
            if(i.getType()==Material.CROSSBOW&&bag.getItem(8)==null)bag.setItem(8,new ItemStack(Material.ARROW,32));
        }
        p.closeInventory();
    }
    private boolean gate(Location a){
        return a.getWorld()==world&&a.getX()>=5&&a.getX()<12&&a.getY()>=140&&a.getY()<147&&a.getBlockZ()==87;
    }
    private void setGate(boolean open){
        gateOpen=open;closeGate=world.getGameTime()+100;
        for(int x=6;x<=10;x++)for(int y=140;y<=143;y++)
            world.getBlockAt(x,y,87).setBlockData(open?Material.AIR.createBlockData():
                Bukkit.createBlockData("minecraft:iron_bars[east=true,west=true]"),false);
        world.playSound(new Location(world,8,141,87),org.bukkit.Sound.BLOCK_IRON_DOOR_OPEN,1,.65f);
    }
    private void trainingTick(){
        if(gateOpen&&world.getGameTime()>=closeGate){
            boolean occupied=world.getPlayers().stream().anyMatch(p->p.getX()>5.5&&p.getX()<11.5&&Math.abs(p.getZ()-87.5)<1&&p.getY()>=139&&p.getY()<144);
            if(!occupied)setGate(false);
        }
        if(world.getGameTime()%4==0)flights.removeIf(id->{
            var e=world.getEntity(id);
            if(e==null||!e.isValid())return true;
            if(!inside(e.getLocation())||e.getTicksLived()>160){e.remove();return true;}
            return false;
        });
    }
    @EventHandler public void launch(org.bukkit.event.entity.ProjectileLaunchEvent e){
        if(e.getEntity().getShooter() instanceof Player p&&practicing(p)){
            flights.add(e.getEntity().getUniqueId());
            if(e.getEntity() instanceof org.bukkit.entity.AbstractArrow a)a.setPickupStatus(org.bukkit.entity.AbstractArrow.PickupStatus.DISALLOWED);
        }
    }
    @EventHandler public void hit(org.bukkit.event.entity.ProjectileHitEvent e){
        if(!flights.contains(e.getEntity().getUniqueId()))return;
        if(e.getHitEntity() instanceof Player p && !practicing(p))e.setCancelled(true);
        if(e.getHitBlock()!=null&&gate(e.getHitBlock().getLocation())&&e.getEntity() instanceof org.bukkit.entity.WindCharge)setGate(!gateOpen);
    }
    @EventHandler public void splash(org.bukkit.event.entity.PotionSplashEvent e){
        if(flights.contains(e.getEntity().getUniqueId()))for(var target:e.getAffectedEntities())
            if(!(target instanceof Player p)||!practicing(p)||p==e.getEntity().getShooter())e.setIntensity(target,0);
    }
    private boolean sameSession(Player p){
        return p.isOnline()&&!p.isDead()&&practicing(p)&&inside(p.getLocation());
    }
    @EventHandler public void use(org.bukkit.event.player.PlayerInteractEvent e){
        Player p=e.getPlayer();
        if(!practicing(p)||e.getHand()!=org.bukkit.inventory.EquipmentSlot.HAND||!e.getAction().isRightClick())return;
        var m=e.getMaterial();
        if(e.getClickedBlock()!=null&&gate(e.getClickedBlock().getLocation())){
            e.setCancelled(true);setGate(!gateOpen);return;
        }
        if(m==Material.LEVER){e.setCancelled(true);if(p.getLocation().distanceSquared(new Location(world,8,141,87))<64)setGate(!gateOpen);}
        if(m==Material.ENDER_EYE){
            e.setCancelled(true);var start=p.getLocation();
            var vec=start.getDirection().setY(0);
            if(vec.lengthSquared()<.001)return;
            var dest=start.clone().add(vec.normalize().multiply(3));
            Bukkit.getScheduler().runTaskLater(plugin,()->{
                if(sameSession(p)&&inside(dest)&&dest.getBlock().isPassable()&&dest.clone().add(0,1,0).getBlock().isPassable())p.teleport(dest);
            },4);
        }
        if(m==Material.PAPER){
            e.setCancelled(true);if(recall.containsKey(p.getUniqueId()))return;
            var start=p.getLocation();recall.put(p.getUniqueId(),start);
            new org.bukkit.scheduler.BukkitRunnable(){
                int t;
                public void run(){
                    if(!sameSession(p)||recall.get(p.getUniqueId())!=start||p.getLocation().distanceSquared(start)>.01){
                        recall.remove(p.getUniqueId(),start);cancel();return;
                    }
                    t+=4;p.sendActionBar(Component.text("回城 / Recall  "+t*100/160+"%"));
                    if(t>=160){recall.remove(p.getUniqueId());cancel();p.teleport(new Location(world,50.5,140,66.5));}
                }
            }.runTaskTimer(plugin,4,4);
        }
    }


    void close() {
        if(gateOpen)setGate(false);
        setFriendlyFire(false);
        for (Player p : world.getPlayers()) {
            if (practicing(p) && !p.isDead()) {
                leave(p);
                p.teleport(lobby());
            }
        }
    }
}
