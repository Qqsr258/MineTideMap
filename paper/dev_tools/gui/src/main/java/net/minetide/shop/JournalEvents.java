package net.minetide.shop;

import java.io.*;
import java.util.*;
import net.kyori.adventure.text.Component;
import org.bukkit.*;
import org.bukkit.entity.*;
import org.bukkit.event.*;
import org.bukkit.event.player.*;
import org.bukkit.event.entity.*;
import org.bukkit.event.vehicle.VehicleExitEvent;
import org.bukkit.inventory.ItemStack;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.scoreboard.Scoreboard;
import static net.kyori.adventure.text.format.NamedTextColor.*;

/** Match-local facts are kept only between roster enrollment and authoritative settlement.
 * Technical advancement pulses are immediately revoked by the calling function. */
final class JournalEvents implements Listener {
    private final Scoreboard board;
    private final AchievementTiers book;
    private final FungusGame fungus;
    private final Map<UUID,Run> roster=new HashMap<>();
    private final Set<Integer> bought=new HashSet<>();
    private final Set<Integer> slackTeams=new HashSet<>();
    private record Door(int x2,int y2,int z2){
        boolean nearby(Location l){
            double x=l.getX()*2-x2,y=l.getY()*2-y2,z=l.getZ()*2-z2;
            return x*x+y*y+z*z<=256;
        }
    }
    private final Map<Integer,Integer> caps=new HashMap<>();
    private static final String[] PERKS={"speed","haste","strength","resistance","vitality","backpack","smith_boost"};
    private int round=-1,map,now,wave=-1;
    private final int[] swept=new int[3];
    private Run operator;
    private boolean self;
    private int enemies;
    private static final int NEVER=-1000000;
    private static final String MINER="mt.station.stranded";
    private final class Run {
        final UUID id;
        final int side;
        int kills,deaths,lifeKills,withoutKill,damage,emeralds,ores,diamonds,spent,gateKills,sonics;
        int husks,archers,lifeMobs,early,loot,richNodes,spores,lastGuard=NEVER;
        int minedAt=NEVER,connectedAt,previousCap,train;
        final Map<Door,Integer> openings=new HashMap<>();
        boolean diedWithEmeralds,forged;
        boolean behind,otherMelee,pickKill,quiet,central,heard,stealth,armed;
        final Map<UUID,Integer> victims=new HashMap<>();
        final LinkedHashSet<Integer> platforms=new LinkedHashSet<>();
        int[] deposit;
        Location rail;
        UUID cart;
        double distance;
        Run(Player p,int team){
            id=p.getUniqueId();side=team;
            book.retain(id);
            distance=book.value(id,"rail_mm")/1000.0;
        }
        void earn(String key){book.award(id,key);}
        int value(String key){return book.value(id,key);}
        void set(String key,int v){book.set(id,key,v);}
        void add(String key,int v){if(v>0)set(key,value(key)+v);}
        String team(){return side==1?"#north":"#east";}
        void resetRail(){
            if(rail!=null)set("rail_mm",(int)Math.round(distance*1000));
            rail=null;train=0;cart=null;
        }
        void death(){
            deaths++;
            if(++withoutKill>=5)earn("who");
            lifeKills=lifeMobs=sonics=0;
            quiet=central=heard=stealth=false;
            minedAt=NEVER;
            previousCap=0;platforms.clear();resetRail();
        }
    }

    JournalEvents(JavaPlugin plugin,Scoreboard board,AchievementTiers book,FungusGame fungus){
        this.board=board;this.book=book;this.fungus=fungus;
        try(var in=new DataInputStream(Objects.requireNonNull(plugin.getResource("fungus-caps.bin")))){
            for(int x;(x=in.read())!=-1;){
                int y=in.readUnsignedByte(),z=in.readUnsignedByte();
                caps.put((y<<16)|(z<<8)|x,in.readUnsignedByte());
            }
        }catch(IOException ex){throw new UncheckedIOException(ex);}
        Bukkit.getPluginManager().registerEvents(this,plugin);
        Bukkit.getScheduler().runTaskTimer(plugin,this::tick,1,1);
        Bukkit.getScheduler().runTaskLater(plugin,()->{
            stranded();
            Bukkit.getOnlinePlayers().forEach(this::history);
        },30);
    }
    private int get(String who,String objective){
        var o=board.getObjective(objective);
        return o==null?0:o.getScore(who).getScore();
    }
    private int match(String name){return get("#"+name,"mtg.match");}
    private boolean formal(){return match("phase")==1&&match("practice")==0&&round==match("round");}
    private Run run(Player p){return p==null||!formal()?null:roster.get(p.getUniqueId());}
    private void history(Player p){
        if(!p.isOnline())return;
        Bukkit.dispatchCommand(Bukkit.getServer().createCommandSender(m->{}),
                "minecraft:execute as "+p.getUniqueId()+" run function hub:profile");
        UUID id=p.getUniqueId();
        int games=get(p.getName(),"mt.hgames"),kills=get(p.getName(),"mt.hkills");
        if(games>0)book.award(id,"hired");
        if(kills>0)book.award(id,"first_blood");
        book.set(id,"attendance",Math.max(games,book.value(p,"attendance")));
        book.set(id,"slayer",Math.max(kills,book.value(p,"slayer")));
    }
    @EventHandler(priority=EventPriority.MONITOR) public void join(PlayerJoinEvent e){
        Player p=e.getPlayer();
        Run r=run(p);
        if(r!=null)r.connectedAt=match("elapsed");
        history(p);
    }
    @EventHandler public void quit(PlayerQuitEvent e){
        talked.remove(e.getPlayer().getUniqueId());
        Run r=roster.get(e.getPlayer().getUniqueId());
        if(r!=null){r.resetRail();r.previousCap=0;r.platforms.clear();r.quiet=false;}
    }
    private void stranded(){
        World w=Bukkit.getWorlds().getFirst();
        Location spot=new Location(w,50.5,160,34.5,0,0);
        w.getChunkAt(spot);
        Villager miner=w.getNearbyEntitiesByType(Villager.class,spot,1).stream()
                .min(Comparator.comparingDouble(v->v.getLocation().distanceSquared(spot))).orElse(null);
        if(miner==null){
            if(!spot.getBlock().isPassable()||!spot.clone().add(0,1,0).getBlock().isPassable())return;
            miner=w.spawn(spot,Villager.class,v->{
                v.setProfession(Villager.Profession.TOOLSMITH);
                v.setAI(false);v.setGravity(false);v.setSilent(true);v.setInvulnerable(true);
                v.setCollidable(false);v.setPersistent(true);v.setRemoveWhenFarAway(false);
            });
        }
        miner.addScoreboardTag(MINER);
    }
    @EventHandler(priority=EventPriority.LOWEST) public void talk(PlayerInteractEntityEvent e){
        Entity v=e.getRightClicked();
        if(!v.getScoreboardTags().contains(MINER))return;
        e.setCancelled(true);
        Player p=e.getPlayer();
        if(e.getHand()!=org.bukkit.inventory.EquipmentSlot.HAND||match("phase")!=0||!p.getScoreboardTags().contains("mtg.member")
                ||p.getGameMode()!=GameMode.ADVENTURE||p.getLocation().distanceSquared(v.getLocation())>20.25)return;
        if(p.getTicksLived()-talked.getOrDefault(p.getUniqueId(),NEVER)<40)return;
        talked.put(p.getUniqueId(),p.getTicksLived());
        boolean zh=p.locale().getLanguage().equals("zh");
        p.sendMessage(Component.text(zh?"被困的检修工  ·  最后一班车":"Stranded Mechanic  ·  Last Shift",GOLD));
        p.sendMessage(Component.text(zh?"“我上来修钟，升降机却准点下班了。”":"“I came up to fix the clock. The lift clocked out on time.”",YELLOW));
        p.sendMessage(Component.text(zh?"“你居然爬上来了！下去替我捎句话，绞盘往左拧，别再往右了！”":"“You climbed all the way up! Tell them to turn the winch LEFT this time!”",WHITE));
        book.award(p.getUniqueId(),"summit");
    }
    private final Map<UUID,Integer> talked=new HashMap<>();

    private void reset(){
        for(Run r:roster.values())r.resetRail();
        book.release();roster.clear();bought.clear();slackTeams.clear();round=-1;operator=null;
        wave=-1;Arrays.fill(swept,0);
    }
    private void enroll(Player p){
        if(match("phase")!=1||match("practice")!=0)return;
        if(round!=match("round")){reset();round=match("round");map=get("#active","mt.maps");now=0;}
        int side=get(p.getName(),"mtg.rside");
        if(side==1||side==2)roster.computeIfAbsent(p.getUniqueId(),id->new Run(p,side));
    }
    private void standings(){
        int diff=get("#north","mtn.emerald")-get("#east","mtn.emerald");
        for(Run r:roster.values())if((r.side==1?diff:-diff)<=-10)r.behind=true;
    }
    private void settle(){
        int winner=match("winner");
        if(winner<0||winner>2)return;
        standings();
        for(Run r:roster.values()){
            r.earn("hired");r.add("attendance",1);
            if(r.deaths==0&&r.kills>=5)r.earn("flawless");
            if(!r.diedWithEmeralds&&r.emeralds>=15)r.earn("safe_passage");
            if(r.forged&&!slackTeams.contains(r.side))r.earn("no_slacking");
            if(r.ores==0&&r.emeralds>=5)r.earn("freeloader");
            if(r.pickKill&&!r.otherMelee)r.earn("pick_only");
            if(r.side!=winner){r.set("unstoppable",0);continue;}
            r.add("unstoppable",1);
            int mask=r.value("won_maps")|(1<<(map-1));
            r.set("won_maps",mask);r.set("all_access",Integer.bitCount(mask&63));
            int own=get(r.team(),"mtn.emerald"),them=get(r.side==1?"#east":"#north","mtn.emerald");
            if(r.behind)r.earn("comeback");
            if(own-them==1)r.earn("hair");
            if(them==0)r.earn("shutout");
            if(own>0&&r.emeralds*5L>=own*4L)r.earn("one_man");
            if(r.damage==0)r.earn("passing");
            if(!bought.contains(r.side))r.earn("no_upgrade");
        }
        reset();
    }
    private static int[] resources(Player p){
        int[] a=new int[4];
        for(ItemStack i:p.getInventory().getContents()){
            if(i==null)continue;
            int k=switch(i.getType()){
                case IRON_INGOT,RAW_IRON -> 0;
                case GOLD_INGOT,RAW_GOLD -> 1;
                case DIAMOND -> 2;
                case EMERALD -> 3;
                default -> -1;
            };
            if(k>=0)a[k]+=i.getAmount();
        }
        return a;
    }
    private void deposit(Run r,Player p){
        if(r.deposit==null)return;
        int[] b=r.deposit,a=resources(p);r.deposit=null;
        int moved=b[3]-a[3];
        if(b[0]>a[0]&&b[1]>a[1]&&b[2]>a[2]&&moved>0)r.earn("collector");
        if(b[0]*3+b[1]*5+b[2]*10+b[3]*20>150*(1+get(r.team(),"mtn.backpack")))r.earn("loaded");
        if(moved>0){
            r.emeralds+=moved;
            if(moved>=10)r.earn("bulk");
            if(now-r.minedAt<=300&&get("#owned_before","mtn.sys")>0)r.earn("express");
            r.minedAt=NEVER;
        }
        if(r.stealth){r.earn("stealth");r.stealth=false;}
        standings();
    }
    private int perks(Run r){
        int n=0;
        for(String s:PERKS)if(get(r.team(),"mtn."+s)>0)n++;
        return n;
    }
    void purchase(Player p,Runnable transaction){
        Run r=run(p);
        if(r==null){transaction.run();return;}
        String team=r.team();
        int before=perks(r),d=get(team,"mtn.diamond"),i=get(team,"mtn.iron"),g=get(team,"mtn.gold");
        transaction.run();
        int used=d-get(team,"mtn.diamond");
        if(used<=0&&i<=get(team,"mtn.iron")&&g<=get(team,"mtn.gold"))return;
        r.add("shopaholic",1);
        r.spent+=Math.max(used,0);
        if(r.spent>=30)r.earn("spender");
        int after=perks(r);
        if(after>before)bought.add(r.side);
        if(after==7)team(r.side,"buying_power");
    }
    private void team(int side,String key){
        for(Run member:roster.values())if(member.side==side)member.earn(key);
    }
    @EventHandler public void pulse(PlayerAdvancementDoneEvent e){
        var key=e.getAdvancement().getKey();
        if(!key.getNamespace().equals("mtach")||!key.getKey().startsWith("journal/"))return;
        String action=key.getKey().substring(8);
        Player p=e.getPlayer();
        if(action.equals("enter")){enroll(p);return;}
        if(!formal())return;
        now=match("elapsed");
        if(action.equals("settle")){settle();return;}
        Run r=roster.get(p.getUniqueId());
        if(r==null)return;
        switch(action){
            case "before" -> r.deposit=resources(p);
            case "after" -> deposit(r,p);
            case "diamond" -> {
                r.diamonds+=get("#ore_amount","mt.ore");
                if(r.diamonds>=20)r.earn("rush");
            }
            case "emerald" -> r.minedAt=now;
            case "gate" -> {operator=r;self=false;enemies=0;}
            case "crushed" -> {
                if(operator!=null){
                    if(operator==r){self=true;r.earn("own_goal");}
                    if(r.side!=operator.side){
                        enemies++;
                        if(++operator.gateKills>=3)operator.earn("lockdown");
                    }
                }
            }
            case "closed" -> {
                if(operator==r){
                    int killed=get("#gate_crushed","mtg.sys");
                    if(self&&enemies>0)r.earn("mole");
                    if(killed>0&&get("#gate_killed","mtg.sys")>0)r.earn("two_birds");
                    if(killed>0)waveKill(r,killed);
                    if(killed>0||enemies>0)r.damage++;
                }
                operator=null;
            }
            case "open","switch" -> {
                r.add("gatekeeper",1);
                if(get("#wind_journal","mtg.sys")==1)r.add("remote",1);
            }
            case "door" -> r.openings.put(new Door(get("#doorX","mtg.sys"),get("#doorY","mtg.sys"),get("#doorZ","mtg.sys")),now);
            case "idle" -> slackTeams.add(r.side);
            case "order" -> {
                r.forged=true;
                var tags=p.getScoreboardTags();
                if(tags.contains("mtj.relay")&&!tags.contains("mtj.idle"))r.earn("relay");
            }
            case "loot" -> {if(++r.loot>=10)r.earn("lucky");}
            case "early" -> {if(++r.early>=5)r.earn("bring");}
            case "recall" -> {if(p.getHealth()>0&&p.getHealth()<=1)r.earn("miracle");}
            case "tools","perfectionist","rework" -> r.earn(action);
            case "rich" -> {
                if(now-r.lastGuard<=2&&++r.richNodes>=3)r.earn("tiger");
                r.stealth=true;
            }
        }
    }
    // The marker belongs to the dropped entity only. Inventory diamonds remain ordinary currency.
    @EventHandler(priority=EventPriority.MONITOR,ignoreCancelled=true)
    public void loot(EntityPickupItemEvent e){
        if(!(e.getEntity() instanceof Player p)||!e.getItem().getScoreboardTags().contains("mtj.loot"))return;
        ItemStack item=e.getItem().getItemStack();
        if(item.getType()!=Material.DIAMOND)return;
        Run r=run(p);if(r==null)return;
        r.loot+=Math.max(0,item.getAmount()-e.getRemaining());
        if(r.loot>=10)r.earn("lucky");
    }
    @EventHandler(ignoreCancelled=true)
    public void merge(ItemMergeEvent e){
        if(e.getEntity().getItemStack().getType()==Material.DIAMOND&&
           e.getEntity().getScoreboardTags().contains("mtj.loot")!=e.getTarget().getScoreboardTags().contains("mtj.loot"))
            e.setCancelled(true);
    }
    private void waveKill(Run r,int n){
        int id=get("#round","mt.wave");
        if(wave!=id){wave=id;Arrays.fill(swept,0);}
        int total=get("#total","mt.wave");
        swept[r.side]+=n;
        if(total>0&&swept[r.side]==total&&get("#sent","mt.wave")>=total)team(r.side,"sweep");
    }

    @EventHandler(priority=EventPriority.MONITOR,ignoreCancelled=true)
    public void mine(org.bukkit.event.block.BlockBreakEvent e){
        Player p=e.getPlayer();Run r=run(p);
        if(r==null)return;
        switch(e.getBlock().getType()){
            case DEEPSLATE_IRON_ORE,DEEPSLATE_GOLD_ORE,DEEPSLATE_DIAMOND_ORE,DEEPSLATE_EMERALD_ORE -> {
                r.ores++;r.add("excavator",1);
                if(map==1&&p.getScoreboardTags().contains("mtn.in")&&!r.heard)r.quiet=true;
                if(map==3&&(fungus.rich(p.getLocation())||fungus.rich(e.getBlock().getLocation()))&&++r.spores>=10)r.earn("spores");
            }
            default -> {}
        }
    }
    private static boolean tide(Entity mob){return mob!=null&&mob.getScoreboardTags().contains("mt_tide");}
    private static boolean pick(Player p){return p.getInventory().getItemInMainHand().getType().name().endsWith("_PICKAXE");}

    @EventHandler(priority=EventPriority.MONITOR,ignoreCancelled=true)
    public void damage(EntityDamageEvent e){
        if(e.getFinalDamage()<=0||!formal())return;
        var source=e.getDamageSource();
        Entity cause=source.getCausingEntity();
        if(cause instanceof Player p&&e.getEntity()!=p&&e.getEntity() instanceof LivingEntity){
            Run r=run(p);
            if(r!=null){
                r.damage++;
                if(source.getDirectEntity()==p&&(e.getCause()==EntityDamageEvent.DamageCause.ENTITY_ATTACK||
                    e.getCause()==EntityDamageEvent.DamageCause.ENTITY_SWEEP_ATTACK)&&!pick(p))r.otherMelee=true;
            }
        }
        if(!(e.getEntity() instanceof Player victim))return;
        Run r=run(victim);if(r==null)return;
        if(map==2&&source.getDamageType().getKey().toString().startsWith("mtguard:"))r.stealth=false;
        if(map==1&&cause instanceof Warden&&e.getCause()==EntityDamageEvent.DamageCause.SONIC_BOOM){
            r.heard=true;r.quiet=false;
            if(victim.getHealth()>e.getFinalDamage()&&++r.sonics>=3)r.earn("ringing");
        }
    }
    @EventHandler(priority=EventPriority.MONITOR,ignoreCancelled=true)
    public void death(EntityDeathEvent e){
        if(!formal())return;
        LivingEntity victim=e.getEntity();
        Player killer=victim.getKiller();
        Entity cause=e.getDamageSource().getCausingEntity();
        if(cause instanceof Player p)killer=p;
        Run r=run(killer);
        if(victim instanceof Player p){
            Run dead=run(p);if(dead==null)return;
            int emeralds=resources(p)[3];
            if(emeralds>0)dead.diedWithEmeralds=true;
            dead.death();
            if(tide(cause))for(Run a:roster.values())
                if(a.side!=dead.side&&a.openings.entrySet().stream().anyMatch(
                        entry->now-entry.getValue()<=200&&entry.getKey().nearby(p.getLocation())))a.earn("assist");
            if(r==null||dead.side==r.side||operator!=null||tide(cause))return;
            r.kills++;r.withoutKill=0;
            r.add("slayer",1);r.earn("first_blood");
            if(++r.lifeKills>=5)r.earn("spree");
            r.victims.put(dead.id,now);
            if(r.victims.values().stream().filter(t->now-t<=100).count()>=2)r.earn("double_kill");
            int foes=0,down=0;
            for(Run b:roster.values())if(b.side!=r.side){
                foes++;if(now-r.victims.getOrDefault(b.id,NEVER)<=200)down++;
            }
            if(foes>=3&&down==foes)r.earn("wipe");
            if(killer.getHealth()>0&&killer.getHealth()<=2)r.earn("last_stand");
            if(emeralds>=5)r.earn("robbery");
            Entity direct=e.getDamageSource().getDirectEntity();
            if(direct==killer&&pick(killer))r.pickKill=true;
            if(direct==killer&&killer.getInventory().getItemInMainHand().getType()==Material.MACE&&killer.getFallDistance()>=10)r.earn("above");
            if(direct instanceof AbstractArrow a&&a.getWeapon()!=null&&a.getWeapon().getType()==Material.CROSSBOW){
                Location l=e.getDamageSource().getSourceLocation();
                Location origin=a.getOrigin();
                if(origin==null)origin=l==null?killer.getLocation():l;
                if(origin.getWorld()==p.getWorld()&&origin.distanceSquared(p.getLocation())>900)r.earn("sharpshooter");
            }
            if(map==1&&get("#anger","mtn.sys")>=300)r.earn("dance");
            if(map==3&&cap(killer)>0)r.earn("intercept");
        }else if(r!=null&&tide(victim)&&operator==null){
            waveKill(r,1);
            if(victim instanceof Husk&&++r.husks>=30)r.earn("husks");
            if(victim instanceof Skeleton&&++r.archers>=10)r.earn("archers");
            if(++r.lifeMobs>=25)r.earn("hunter");
            if(nearBase(r,victim.getLocation()))r.add("defender",1);
        }
    }
    private static final int[][] SPAWNS={{},{40,24,104,88},{41,115,87,115},{55,140,105,140},{15,16,112,111},{11,63,116,63},{63,12,63,115}};
    private boolean nearBase(Run r,Location l){
        int i=(r.side-1)*2;
        double dx=l.getX()-SPAWNS[map][i]-.5,dz=l.getZ()-SPAWNS[map][i+1]-.5;
        return dx*dx+dz*dz<=400;
    }
    @EventHandler(priority=EventPriority.MONITOR) public void retire(PlayerAdvancementDoneEvent e){
        var key=e.getAdvancement().getKey();
        if(!key.getNamespace().equals("mtach")||!key.getKey().equals("journal/brake")||operator==null)return;
        Player p=e.getPlayer();
        if(!p.getUniqueId().equals(operator.id))return;
        int pid=get(p.getName(),"mt.pid");
        for(Entity mob:p.getWorld().getEntitiesByClass(Husk.class)){
            if(!mob.getScoreboardTags().contains("mt.journal_crush"))continue;
            if(map==3?fungus.chasing(mob,p):pid>0&&get(mob.getUniqueId().toString(),"mt.target")==pid)
                operator.earn("brake");
        }
    }
    private int cap(Player p){
        Location l=p.getLocation();
        int y=l.getBlockY()-1;
        if(y<85||y>100||!p.isOnGround())return 0;
        return caps.getOrDefault((y<<16)|(l.getBlockZ()<<8)|l.getBlockX(),0);
    }
    private void platforms(Run r,Player p){
        if(!p.isOnGround())return;
        int cap=cap(p);
        if(cap==0){r.platforms.clear();r.previousCap=0;return;}
        if(r.previousCap==cap)return;
        r.previousCap=cap;
        while(r.platforms.contains(cap))r.platforms.removeFirst();
        r.platforms.add(cap);
        if(r.platforms.size()>=10)r.earn("flyer");
    }
    private static final int[][] ENDS={{52,51,125},{108,51,125},{81,18,120}};
    private static int station(Location l){
        if(Math.abs(l.getY()-77)>2)return 0;
        for(int i=0;i<ENDS.length;i++){
            int[] a=ENDS[i];
            for(int j=1;j<=2;j++){
                int x=i==2&&j==2?79:a[0];
                if(Math.abs(l.getBlockX()-x)<=1&&Math.abs(l.getBlockZ()-a[j])<=2)return (i+1)*(j==1?1:-1);
            }
        }
        return 0;
    }
    private void train(Run r,Player p){
        if(!(p.getVehicle() instanceof Minecart c)){r.resetRail();return;}
        Location l=c.getLocation();
        int end=station(l);
        if(!c.getUniqueId().equals(r.cart)||r.rail==null||l.distanceSquared(r.rail)>4){
            r.resetRail();r.cart=c.getUniqueId();r.train=end;
        }else{
            int before=(int)r.distance;
            r.distance+=Math.sqrt(l.distanceSquared(r.rail));
            if((int)r.distance!=before)r.set("railway",(int)r.distance);
            if(r.train==0)r.train=end;
            else if(r.train==-end)r.earn("last_train");
        }
        r.rail=l;
    }
    @EventHandler(ignoreCancelled=true) public void exit(VehicleExitEvent e){
        if(e.getExited() instanceof Player p){
            Run r=run(p);if(r!=null)r.resetRail();
        }
    }
    private void tick(){
        if(roster.isEmpty())return;
        if(!formal()){reset();return;}
        now=match("elapsed");
        for(Player p:Bukkit.getOnlinePlayers()){
            Run r=roster.get(p.getUniqueId());
            if(r==null)continue;
            if(now-r.connectedAt>=36000&&match("deadline")==0&&!book.done(p,"overtime"))r.earn("overtime");
            if(p.isDead()||p.getGameMode()==GameMode.SPECTATOR||!p.getScoreboardTags().contains("mtg.kitted"))continue;
            if(now%10==0&&!r.armed){
                var inv=p.getInventory();
                if(inv.getHelmet()!=null&&inv.getHelmet().getType()==Material.DIAMOND_HELMET&&
                   inv.getLeggings()!=null&&inv.getLeggings().getType()==Material.DIAMOND_LEGGINGS&&
                   inv.getBoots()!=null&&inv.getBoots().getType()==Material.DIAMOND_BOOTS){
                    r.earn("equipped");r.armed=true;
                }
            }
            if(map==1){
                boolean in=p.getScoreboardTags().contains("mtn.in");
                if(r.central&&!in){
                    if(r.quiet&&!r.heard)r.earn("quiet");
                    r.quiet=false;r.heard=false;
                }
                r.central=in;
            }
            if(map==2){
                int n=0;
                for(String tag:List.of("mtj.nw","mtj.ne","mtj.sw","mtj.se")){
                    if(p.getScoreboardTags().contains(tag)){n++;p.removeScoreboardTag(tag);}
                }
                if(n>0)r.lastGuard=now;
                if(n>=2)r.earn("chase");
            }
            if(map==3){platforms(r,p);train(r,p);}
        }
    }
}

