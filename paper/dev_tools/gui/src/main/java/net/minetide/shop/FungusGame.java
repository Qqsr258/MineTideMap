package net.minetide.shop;

import java.util.*;
import java.io.*;
import org.bukkit.*;
import org.bukkit.entity.*;
import org.bukkit.event.*;
import org.bukkit.event.entity.*;
import org.bukkit.event.player.*;
import org.bukkit.event.vehicle.*;
import org.bukkit.inventory.*;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.potion.*;
import org.bukkit.scoreboard.Scoreboard;
import org.bukkit.util.Vector;
import org.bukkit.persistence.PersistentDataType;
import org.bukkit.craftbukkit.inventory.CraftItemStack;
import net.minecraft.core.component.DataComponents;
import net.kyori.adventure.text.format.NamedTextColor;
import net.kyori.adventure.text.Component;

final class FungusGame implements Listener {
    private final JavaPlugin plugin;
    private final Scoreboard board;
    private final World world;
    private final byte[] safe,rich,parkour;
    private final FungusRadar radar;
    private final FungusRoutes[] routes = new FungusRoutes[12];
    private final NamespacedKey suspended;
    private final Map<UUID, Exposure> exposures = new HashMap<>();
    private final Map<UUID, Walker> runners = new HashMap<>();
    private final Map<Integer, Chase> squads = new HashMap<>();
    private final Set<Minecart> carts = new HashSet<>();
    private int clock,lastSent;
    private boolean wasActive;
    private final org.bukkit.command.CommandSender silent;
    FungusGame(JavaPlugin instance,Scoreboard main){
        suspended=new NamespacedKey(instance,"exposure");
        plugin=instance;board=main;world=ArenaDistricts.world(3);
        silent=Bukkit.getServer().createCommandSender(m -> {});
        try(InputStream jumps=plugin.getResource("fungus-parkour.bin");InputStream c=plugin.getResource("fungus-rich.bin");InputStream a=plugin.getResource("fungus-safe.bin");InputStream b=plugin.getResource("fungus-floor.bin")){
            safe=a.readAllBytes();rich=c.readAllBytes();parkour=jumps.readAllBytes();
            byte[] floor=b.readAllBytes();
            radar=new FungusRadar(world,floor);
            if(parkour.length!=safe.length || rich.length!=safe.length || safe.length!=204800 || floor.length!=25600)throw new IOException("Wrong fungus extent");
            for(int i=0;i<12;i++)routes[i]=new FungusRoutes(floor,i);
        }catch(IOException ex){throw new IllegalStateException(ex);}
        Bukkit.getPluginManager().registerEvents(this,plugin);
        Bukkit.getScheduler().runTaskTimer(plugin,this::tick,1,1);
    }
    static int get(Scoreboard b,String obj,String who){
        var o=b.getObjective(obj);return o==null?0:o.getScore(who).getScore();
    }
    static boolean enabled(Scoreboard b){
        return get(b,"mt.maps","#active")==3 && get(b,"mtg.match","#phase")==1 && get(b,"mt.maps","#build")==0;
    }
    boolean active(Player p){
        var tags=p.getScoreboardTags();
        return ArenaDistricts.arena(p.getWorld()) && !p.isDead() && p.getGameMode()!=GameMode.SPECTATOR && tags.contains("mtg.kitted") && tags.contains("mtg.play") && !tags.contains("mtg.down");
    }
    boolean rich(Location l){return marked(rich,l);}
    boolean chasing(Entity mob,Player p){
        Chase chase=squads.get(get(board,"mt.squad",mob.getUniqueId().toString()));
        return chase!=null && chase.target==p && clock<chase.until;
    }
    private boolean inside(Location l) {return marked(safe,l);}
    private static boolean marked(byte[] mask,Location l) {
        int x=l.getBlockX(),z=l.getBlockZ(),y=l.getBlockY()-64;
        if(x<0||x>=160||z<0||z>=160||y<0||y>=64)return false;
        int bit=(y*160+z)*160+x;
        return (mask[bit>>3] & (1<<(bit&7)))!=0;
    }
    private void parkourSpeed(Player p) {
        var team=board.getEntryTeam(p.getName());
        if(team==null)return;
        String side=switch(team.getName()) {
            case "mt_north" -> "#north";
            case "mt_east" -> "#east";
            default -> null;
        };
        if(side==null)return;
        int amplifier=get(board,"mtn.speed",side)==1 ? 2 : 1;
        var speed=p.getPotionEffect(PotionEffectType.SPEED);
        if(speed!=null && (speed.getAmplifier()>amplifier ||
            (speed.getAmplifier()==amplifier && (speed.isInfinite() || speed.getDuration()>2))))return;
        // A short overlay lets vanilla restore any hidden team buff on leaving.
        p.addPotionEffect(new PotionEffect(PotionEffectType.SPEED,4,amplifier,false,false,true));
    }

    // Common scale keeps all three rates exact when crossing a boundary.
    private static final int FULL=1600, OUTSIDE=FULL/50, MINE=FULL/320, RECOVER=FULL/100;
    private final class Exposure {
        int points,immune;
        boolean channelBusy(Player p){
            String n=p.getName();
            var blink=board.getObjective("mtn.bl_due");
            return get(board,"mtg.work",n)>0 || get(board,"mtn.recall",n)>0 ||
                get(board,"mtr.hand",n)>0 || (blink!=null && blink.getScore(n).isScoreSet() && blink.getScore(n).getScore()>=0);
        }
        final Set<PotionEffectType> applied=new HashSet<>();
        void apply(Player p,PotionEffectType type,int level){
            var old=p.getPotionEffect(type);
            if(old!=null && old.getAmplifier()>=level)return;
            p.addPotionEffect(new PotionEffect(type,PotionEffect.INFINITE_DURATION,level,false,false,true));
            applied.add(type);
        }
        void removeOwned(Player p,PotionEffectType type){
            if(!applied.remove(type))return;
            var effect=p.getPotionEffect(type);
            if(effect!=null && effect.isInfinite() && effect.getAmplifier()==(type==PotionEffectType.WITHER?2:0))
                p.removePotionEffect(type);
        }
        void clear(Player p){
            removeOwned(p,PotionEffectType.NAUSEA);
            removeOwned(p,PotionEffectType.WITHER);
            removeOwned(p,PotionEffectType.BLINDNESS);
        }
        void close(Player p){
            clear(p);
            if(p.removeScoreboardTag("mtf.toxic") && active(p)){
                if(!channelBusy(p))p.sendActionBar(Component.empty());
                p.addScoreboardTag("mtg.redraw_weight");
            }
        }
        boolean atRisk;
        boolean update(Player p,int dose){
            if(atRisk&&dose==0){
                if(get(board,"mtg.match","#practice")==0)AchievementTiers.signal(p,"hazard");
                atRisk=false;
            }
            boolean shield=immune>0;
            if(shield)immune--;
            if(dose==0)points=Math.max(0,points-RECOVER);
            else if(!shield)points=Math.min(FULL,points+dose);
            if(points==0 && !shield){close(p);return false;}
            boolean critical=dose>0 && points==FULL && !shield;
            if(critical)atRisk=true;
            if(shield)clear(p);
            else {
                if(dose==OUTSIDE || critical)apply(p,PotionEffectType.NAUSEA,0);
                if(critical){
                    apply(p,PotionEffectType.WITHER,2);
                    apply(p,PotionEffectType.BLINDNESS,0);
                }else{
                    removeOwned(p,PotionEffectType.WITHER);
                    removeOwned(p,PotionEffectType.BLINDNESS);
                }
            }
            if(channelBusy(p))return true;
            String key=shield?"immune":critical?"warning":"poison";
            NamedTextColor color=shield?NamedTextColor.AQUA:NamedTextColor.LIGHT_PURPLE;
            int amount=shield?(immune+1)*(FULL/100):points;
            int full=amount==FULL?15:Math.max(1,amount*15/FULL);
            p.sendActionBar(Component.translatable("minetide.fungus."+key,shield?"免疫":critical?"生物危害！立即返回！":"中毒").color(critical?NamedTextColor.RED:color)
                .append(Component.text("  "+"▌".repeat(full),color))
                .append(Component.text("▌".repeat(15-full),NamedTextColor.DARK_GRAY))
                .append(Component.text("  "+(shield?(immune/20+1)+"s":(amount*100/FULL)+"%"),NamedTextColor.WHITE)));
            return true;
        }
    }
    private Exposure exposure(Player p){
        return exposures.computeIfAbsent(p.getUniqueId(),id->{p.addScoreboardTag("mtf.toxic");return new Exposure();});
    }
    @EventHandler(ignoreCancelled=true,priority=EventPriority.HIGHEST)
    public void eat(PlayerItemConsumeEvent e){
        Player p=e.getPlayer();
        if(e.getItem().getType()!=Material.GOLDEN_APPLE || !enabled(board)||!active(p))return;
        if(inside(p.getLocation()) && !marked(rich,p.getLocation()) && !exposures.containsKey(p.getUniqueId()))return;
        e.setCancelled(true);
        var item=p.getInventory().getItem(e.getHand());
        if(item.getType()!=Material.GOLDEN_APPLE)return;
        item.subtract(1);
        Exposure state=exposure(p);
        if(state.points==FULL&&state.immune==0&&get(board,"mtg.match","#practice")==0)
            AchievementTiers.signal(p,"antidote");
        state.immune=100;state.clear(p);
        p.playSound(p.getLocation(),Sound.ITEM_HONEY_BOTTLE_DRINK,1,1.2f);
    }
    private void forget(Player p){
        Exposure old=exposures.remove(p.getUniqueId());if(old!=null)old.close(p);
    }
    // Preserve accumulated dose, but let apple time elapse. Slot 2 used to be a 0/1 latch.
    @EventHandler public void leave(PlayerQuitEvent e){
        Player p=e.getPlayer();
        Exposure state=exposures.get(p.getUniqueId());
        if(state!=null && enabled(board) && !p.isDead()){
            p.getPersistentDataContainer().set(suspended,PersistentDataType.INTEGER_ARRAY,new int[]{
                get(board,"mtg.match","#round"),state.points,FULL,
                get(board,"mtg.match","#elapsed")+state.immune});
        }
        forget(p);
    }
    @EventHandler public void rejoin(PlayerJoinEvent e){
        Player p=e.getPlayer();
        var data=p.getPersistentDataContainer();
        int[] saved=data.get(suspended,PersistentDataType.INTEGER_ARRAY);
        if(saved==null)return;
        data.remove(suspended);
        if(saved.length!=4 || !enabled(board) || !active(p) || saved[0]!=get(board,"mtg.match","#round"))return;
        Exposure state=exposure(p);
        state.points=Math.clamp(saved[2]==FULL?saved[1]:saved[1]*(FULL/200),0,FULL);
        state.immune=Math.clamp(saved[3]-get(board,"mtg.match","#elapsed"),0,100);
    }
    @EventHandler public void death(PlayerDeathEvent e){forget(e.getEntity());}
    boolean token(ItemStack item){
        if(item==null||item.getType()!=Material.MINECART)return false;
        var data=CraftItemStack.asNMSCopy(item).get(DataComponents.CUSTOM_DATA);
        return data!=null&&data.copyTag().getBoolean("mtf_cart");
    }
    @EventHandler(priority=EventPriority.HIGHEST)
    public void ride(PlayerInteractEvent e){
        if(!e.getAction().isRightClick()||!token(e.getItem()))return;
        e.setCancelled(true);
        Player p=e.getPlayer();var rail=e.getClickedBlock();
        if(rail==null||!Tag.RAILS.isTagged(rail.getType())||!enabled(board)||!active(p)||p.isInsideVehicle()||e.getHand()==null)return;
        Location target=rail.getLocation().add(.5,.08,.5);
        if(!inside(target)||!world.getNearbyEntitiesByType(Minecart.class,target,.85).isEmpty())return;
        Minecart cart=world.spawn(target,org.bukkit.entity.minecart.RideableMinecart.class,entity->{
            entity.addScoreboardTag("mtf.cart");entity.setPersistent(false);
        });
        if(!cart.addPassenger(p)){cart.remove();return;}
        carts.add(cart);
        p.getInventory().getItem(e.getHand()).subtract(1);
    }
    @EventHandler(ignoreCancelled=true) public void dismount(VehicleExitEvent e){
        if(!(e.getVehicle() instanceof Minecart cart) || !carts.contains(cart))return;
        Location seat=cart.getLocation();
        Bukkit.getScheduler().runTask(plugin,()->{
            if(!cart.isEmpty())return;
            carts.remove(cart);cart.remove();
            if(!(e.getExited() instanceof Player p)||!p.isOnline()||!enabled(board)||!active(p)||p.isInsideVehicle()
                    ||p.getLocation().distanceSquared(seat)>12 || !covered(seat))return;
            // Never strand a rider inside the one-block bore. Use the closest open part of this same line.
            for(int radius=1;radius<=28;radius++)for(int sign:new int[]{-1,1}){
                int z=seat.getBlockZ()+radius*sign;
                if(z<51||z>125)continue;
                var rail=world.getBlockAt(seat.getBlockX(),77,z);
                if(Tag.RAILS.isTagged(rail.getType()) && rail.getRelative(0,1,0).isPassable()
                        && rail.getRelative(0,2,0).isPassable()){
                    Location target=rail.getLocation().add(.5,.1,.5);
                    target.setDirection(p.getLocation().getDirection());p.teleport(target);return;
                }
            }
        });
    }
    private boolean covered(Location loc){
        int x=loc.getBlockX(),z=loc.getBlockZ();
        return loc.getWorld()==world && (x==52||x==108) && z>=51 && z<=125 &&
            world.getBlockAt(x,78,z).getType()==Material.BLACK_STAINED_GLASS;
    }
    @EventHandler(ignoreCancelled=true)
    public void tunnel(EntityDamageEvent e){
        if(e.getCause()==EntityDamageEvent.DamageCause.SUFFOCATION && e.getEntity() instanceof Player p
                && p.getVehicle() instanceof Minecart c && carts.contains(c) && covered(c.getLocation()))e.setCancelled(true);
    }
    @EventHandler public void protect(VehicleDamageEvent e){if(carts.contains(e.getVehicle()))e.setCancelled(true);}
    @EventHandler public void collision(VehicleEntityCollisionEvent e){
        if(carts.contains(e.getVehicle()) || e.getEntity().getScoreboardTags().contains("mt_tide"))e.setCancelled(true);
    }
    private static final int[][] GATES={{56,80},{61,46},{40,113},{59,22},{104,80},{99,46},{120,113},{101,22}};
    @EventHandler(priority=EventPriority.HIGH,ignoreCancelled=true)
    public void wind(ProjectileHitEvent ev){
        if(!(ev.getEntity() instanceof WindCharge shot)||!(shot.getShooter() instanceof Player p)||!enabled(board)||!active(p))return;
        var loc=ev.getHitBlock()!=null?ev.getHitBlock().getLocation():shot.getLocation();
        if(loc.getY()<76 || loc.getY()>83)return;
        for(int i=0;i<GATES.length;i++){
            boolean cross=i%4==2;
            int dx=Math.abs(loc.getBlockX()-GATES[i][0]),dz=Math.abs(loc.getBlockZ()-GATES[i][1]);
            if((cross?dz:dx)>1 || (cross?dx:dz)>3)continue;
            String gate="abcn".charAt(i%4)+(i<4?"1":"2");
            var launch=shot.getPersistentDataContainer().get(new NamespacedKey(plugin,"wind_launch"),PersistentDataType.LIST.doubles());
            var flag=board.getObjective("mtg.sys").getScore("#wind_far");
            boolean far=launch!=null && launch.size()==3 && loc.clone().add(.5,.5,.5).distanceSquared(new Location(world,launch.get(0),launch.get(1),launch.get(2)))>64;
            flag.setScore(far?1:0);
            try{Bukkit.dispatchCommand(silent,"minecraft:execute as "+p.getUniqueId()+" at @s run function mtgate:fungus/"+gate+"/use");}finally{flag.setScore(0);}
            return;
        }
    }
    static final class Walker {
        final Mob mob;
        final int route;
        int lastHit,stall,lastGoal=-1;
        Walker(Mob m,int k){mob=m;route=k;mob.setAware(false);mob.setCollidable(false);}
    }
    static final class Chase {
        Player target;
        int until;
    }
    // A bounded Dijkstra search shared at squad acquisition; never invoke native pathfinding.
    private final int[] seen=new int[25600],dist=new int[25600],first=new int[25600];
    private int epoch;
    private record Node(int tile,int cost) {}
    private int path(FungusRoutes r, Location from, Location to, int range) {
        if(Math.abs(from.getY()-to.getY())>1.6||from.distanceSquared(to)>range*range)return -1;
        int s=r.cell(from.getX(),from.getZ()), end=r.cell(to.getX(),to.getZ());
        if(s==0||end==0||r.cost[end]==0)return -1;
        if(r.clear(from.getX(),from.getZ(),to.getX(),to.getZ()))return end;
        ++epoch;
        var open=new PriorityQueue<Node>(Comparator.comparingInt(Node::cost));
        seen[s]=epoch;dist[s]=0;first[s]=s;open.add(new Node(s,0));
        while(!open.isEmpty()){
            Node n=open.poll();int v=n.tile();
            if(n.cost()!=dist[v])continue;
            if(v==end)return first[v];
            for(int i=0;i<8;i++){
                int dx=FungusRoutes.DX[i],dz=160*FungusRoutes.DZ[i],q=v+dx+dz;
                int len=n.cost()+(i<4?10:14);
                if(len>10*range||r.cost[q]==0||r.cost[v+dx]==0||r.cost[v+dz]==0||seen[q]==epoch&&dist[q]<=len)continue;
                seen[q]=epoch;dist[q]=len;first[q]=v==s?q:first[v];open.add(new Node(q,len));
            }
        }
        return -1;
    }
    private void move(FungusRoutes r,Walker s,List<Player> players){
        Mob mob=s.mob; Location pos=mob.getLocation();
        double x=pos.getX(),z=pos.getZ();
        int k=s.route, goal=r.steer(k,x,z);
        int end=FungusRoutes.END[k];
        if(Math.hypot(end%160+.5-x,end/160+.5-z)<.75){
            var obj=board.getObjective("mt.wave");
            var arrived=obj.getScore("#arrived");arrived.setScore(arrived.getScore()+1);
            world.spawnParticle(Particle.REVERSE_PORTAL,pos.clone().add(0,1,0),12,.3,.5,.3,.05);
            mob.remove();return;
        }
        Player target=null;
        if(mob instanceof Skeleton archer){
            if(clock>=s.lastHit){
                double best=144;
                for(Player p:players){
                    double d=pos.distanceSquared(p.getLocation());
                    if(d<=best && archer.hasLineOfSight(p)){target=p;best=d;}
                }
                if(target!=null){
                    var eq=archer.getEquipment();var bow=eq.getItemInMainHand();
                    eq.setItemInMainHand(new ItemStack(Material.BOW),true);
                    try{archer.rangedAttack(target,1f);}finally{eq.setItemInMainHand(bow,true);}
                    s.lastHit=clock+40;
                }else s.lastHit=clock+6;
            }
        }else if(!players.isEmpty()){
            int group=get(board,"mt.squad",mob.getUniqueId().toString());
            Chase c=squads.computeIfAbsent(group,q->new Chase());
            if(c.target!=null && (!players.contains(c.target)||clock>=c.until))c.target=null;
            if(clock%5==group%5){
                if(c.target==null){
                    double best=65;
                    for(Player p:players){
                        Location l=p.getLocation();double d=l.distanceSquared(pos);
                        if(d<best && path(r,pos,l,8)>=0){best=d;c.target=p;c.until=clock+100;}
                    }
                }else if(path(r,pos,c.target.getLocation(),8)>=0)c.until=clock+100;
            }
            target=c.target;
            if(target!=null){
                Location targetPos=target.getLocation();
                if(clock>=s.lastHit && pos.distanceSquared(targetPos)<3.7 && mob.hasLineOfSight(target)){
                    mob.attack(target);s.lastHit=clock+20;
                }
                int step=r.clear(x,z,targetPos.getX(),targetPos.getZ())?r.cell(targetPos.getX(),targetPos.getZ()):(
                    (clock+mob.getEntityId())%5==0?path(r,pos,targetPos,11):s.lastGoal);
                if(step>=0&&r.cost[step]!=0)goal=step;
                s.lastGoal=step;
            }
        }
        if(goal<0||pos.getY()<75||pos.getY()>81){
            if(++s.stall>=100){mob.remove();var stranded=board.getObjective("mt.wave").getScore("#stranded");stranded.setScore(stranded.getScore()+1);}
            return;
        }
        s.stall=0;
        if(mob.getNoDamageTicks()>mob.getMaximumNoDamageTicks()/2+4)return;
        double dx=goal%160+.5-x,dz=goal/160+.5-z;
        double speed=.173/Math.max(.175,Math.hypot(dx,dz));
        mob.setRotation((float)Math.toDegrees(Math.atan2(-dx,dz)),0);
        mob.setVelocity(new Vector(speed*dx,mob.getVelocity().getY(),speed*dz));
    }
    private void tick(){
        clock++;
        boolean on=enabled(board);
        if(clock%8==0 && get(board,"mt.maps","#active")==3 && get(board,"mt.maps","#build")==0)
            radar.draw(runners.values());
        if(!on && !wasActive)return;
        wasActive=on;
        List<Player> players=new ArrayList<>();
        for(Player p:world.getPlayers()){
            if(!on||!active(p)){forget(p);continue;}
            players.add(p);
            Location here=p.getLocation();
            if(marked(parkour,here))parkourSpeed(p);
            int dose=!inside(here)?OUTSIDE:marked(rich,here)?MINE:0;
            if((dose!=0||exposures.containsKey(p.getUniqueId()))&&!exposure(p).update(p,dose))exposures.remove(p.getUniqueId());
        }
        carts.removeIf(cart->{
            if(!cart.isValid())return true;
            if(!on||cart.isEmpty()){cart.remove();return true;}
            return false;
        });
        if(!on||get(board,"mt.wave","#active")!=1){
            for(var s:runners.values())if(s.mob.isValid()&&!s.mob.isDead())s.mob.remove();
            runners.clear();squads.clear();return;
        }
        int mode=get(board,"mt.gate","#fa1")==1?1:get(board,"mt.gate","#fa2")==1?2:0;
        mode+=3*get(board,"mt.gate","#fn1")+6*get(board,"mt.gate","#fn2");
        if(get(board,"mt.wave","#sent")!=lastSent || runners.isEmpty() || clock%20==0){
            lastSent=get(board,"mt.wave","#sent");
            for(Entity e:world.getEntitiesByClasses(Husk.class,Skeleton.class)){
                if(runners.containsKey(e.getUniqueId())||!e.getScoreboardTags().contains("mt_tide"))continue;
                for(int i=0;i<4;i++)if(e.getScoreboardTags().contains("mtf.route"+i)){
                    runners.put(e.getUniqueId(),new Walker((Mob)e,i));break;
                }
            }
        }
        for(Iterator<Walker> it=runners.values().iterator();it.hasNext();){
            Walker s=it.next();
            if(!s.mob.isValid()||s.mob.isDead()||!s.mob.getScoreboardTags().contains("mt_tide")){it.remove();continue;}
            move(routes[mode],s,players);
        }
    }
}
