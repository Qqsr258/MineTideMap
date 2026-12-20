package net.minetide.shop;

import java.util.*;
import org.bukkit.*;
import org.bukkit.block.Block;
import org.bukkit.block.data.BlockData;
import org.bukkit.entity.*;
import org.bukkit.event.*;
import org.bukkit.event.block.Action;
import org.bukkit.event.player.*;
import org.bukkit.inventory.EquipmentSlot;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.scoreboard.Scoreboard;
import org.bukkit.util.Vector;
import net.kyori.adventure.text.Component;
import static net.kyori.adventure.text.format.NamedTextColor.*;

/** Each shaft has one cabin. Only the parked car is solid. */
final class StationTransit implements Listener {
    private static final int LOWER=140, UPPER=150, TIME=30, DOOR=53;
    // A non-zero transform at both floors gives even a newly tracking client a starting pose.
    private static final int ANCHOR=(LOWER+UPPER)/2;
    private static final String BUTTON="minecraft:stone_button[face=wall,facing=north]";
    private final JavaPlugin plugin;
    private final Scoreboard board;
    private final World world;
    private final List<Lift> lifts=new ArrayList<>();
    private record Part(int dx,int dy,int z,Material type){}
    private final List<Part> parts=new ArrayList<>();

    StationTransit(JavaPlugin plugin,Scoreboard board){
        this.plugin=plugin;
        this.board=board;
        world=Bukkit.getWorlds().getFirst();
        for(int x=-2;x<=2;x++)for(int z=54;z<=58;z++){
            boolean edge=Math.abs(x)==2||Math.abs(z-56)==2;
            boolean corner=Math.abs(x)==2&&Math.abs(z-56)==2;
            parts.add(new Part(x,-1,z,edge?Material.WAXED_CUT_COPPER:Material.DARK_OAK_PLANKS));
            parts.add(new Part(x,4,z,edge?Material.WAXED_OXIDIZED_CUT_COPPER:
                    Math.abs(x)==1&&z!=56?Material.OCHRE_FROGLIGHT:Material.DARK_OAK_PLANKS));
            if(corner)for(int y=0;y<4;y++)
                parts.add(new Part(x,y,z,y==2?Material.OCHRE_FROGLIGHT:Material.WAXED_OXIDIZED_CUT_COPPER));
        }
        Bukkit.getPluginManager().registerEvents(this,plugin);
        Bukkit.getScheduler().runTaskLater(plugin,this::install,5L);
    }
    private void install(){
        var match=board.getObjective("mtg.match");
        if(match==null||match.getScore("#room").getScore()!=2)return;
        for(int x=0;x<=6;x++)world.getChunkAt(x,3);
        if(match.getScore("#transit").getScore()!=1){
            // Never rebuild a different lobby or an uninitialised world.
            if(world.getBlockAt(24,139,52).getType()!=Material.POLISHED_DEEPSLATE||world.getBlockAt(76,139,52).getType()!=Material.POLISHED_DEEPSLATE)return;
            Bukkit.dispatchCommand(Bukkit.getConsoleSender(),"minecraft:function hub:transit/install");
            if(match.getScore("#transit").getScore()!=1){
                plugin.getLogger().warning("Station transit layout missing");return;
            }
        }
        for(int x:new int[]{24,76}){
            Lift lift=new Lift(x);
            lift.dock();
            lifts.add(lift);
        }
        world.getPlayers().forEach(this::recover);
        Bukkit.getScheduler().runTaskTimer(plugin,()->{for(Lift lift:lifts)lift.tick();},1L,1L);
        plugin.getLogger().info("Station transit ready (2 resident cars, 30 ticks)");
    }
    void close(){
        for(Lift lift:lifts)lift.close();
    }
    @EventHandler public void press(PlayerInteractEvent event){
        Block b=event.getClickedBlock();
        if(event.getAction()!=Action.RIGHT_CLICK_BLOCK||b==null||b.getWorld()!=world||
                b.getType()!=Material.STONE_BUTTON||event.getHand()!=EquipmentSlot.HAND)return;
        int y=b.getY()-1;
        if(y!=LOWER&&y!=UPPER)return;
        Player p=event.getPlayer();
        for(Lift lift:lifts){
            boolean outside=b.getX()==lift.x+2 && b.getZ()==52;
            boolean inside=b.getX()==lift.x && b.getZ()==58;
            if(!outside&&!inside)continue;
            event.setCancelled(true);
            if(p.isDead()||p.getGameMode()==GameMode.SPECTATOR||Math.abs(p.getY()-y)>2)return;
            if(outside&&p.getZ()>=DOOR+1)return;
            if(inside&&(!lift.inCar(p)||lift.level!=y))return;
            lift.request(p,outside?y:other(y));
            return;
        }
    }
    private static int other(int y){return y==LOWER?UPPER:LOWER;}
    // Hold the horizontal footprint while the collision blocks are replaced by displays.
    @EventHandler(ignoreCancelled=true) public void move(PlayerMoveEvent e){
        if(e instanceof PlayerTeleportEvent || !e.hasChangedPosition())return;
        for(Lift l:lifts)if(l.riders.contains(e.getPlayer().getUniqueId())){
            var to=e.getTo();
            to.setX(e.getFrom().getX());
            to.setZ(e.getFrom().getZ());
            e.setTo(to);
            return;
        }
    }
    @EventHandler public void join(PlayerJoinEvent e){recover(e.getPlayer());}
    private void recover(Player p){
        if(p.getWorld()!=world||p.getY()<138||p.getY()>=158)return;
        for(Lift l:lifts)if(l.inCar(p)&&(l.moving()||p.getY()<l.level||p.getY()>l.level+2.2))
            l.outside(p,l.moving()?other(l.level):l.level);
    }
    @EventHandler public void quit(PlayerQuitEvent e){
        for(Lift l:lifts)l.riders.remove(e.getPlayer().getUniqueId());
    }
    private final class Lift {
        final int x;
        final String key;
        final Set<UUID> riders=new HashSet<>();
        final Map<BlockDisplay,BlockData> displays=new LinkedHashMap<>();
        int level,elapsed=-1;
        Lift(int x){
            this.x=x;key="#lift"+x;
            level=board.getObjective("mtg.match").getScore(key).getScore()==UPPER?UPPER:LOWER;
            world.addPluginChunkTicket(x>>4,3,plugin);
            createDisplays();
        }
        boolean moving(){return elapsed>=0;}
        boolean inCar(Player p){
            return Math.abs(p.getX()-x-.5)<2.5 && p.getZ()>=54 && p.getZ()<59;
        }
        void outside(Player p,int y){
            var dst=p.getLocation();
            dst.set(x+.5,y,51.5);
            p.teleport(dst);p.setFallDistance(0);
        }
        void gate(int y,boolean closed){
            for(int u=-1;u<=1;u++)for(int v=0;v<4;v++){
                Material type=v==0||v==3?Material.WAXED_OXIDIZED_CUT_COPPER:Material.LIGHT_BLUE_STAINED_GLASS;
                world.getBlockAt(x+u,y+v,DOOR).setType(closed?type:Material.AIR,false);
            }
        }
        void cabin(int y,boolean solid){
            for(Part part:parts)world.getBlockAt(x+part.dx,y+part.dy,part.z)
                    .setType(solid?part.type:Material.AIR,false);
            world.getBlockAt(x,y+1,58).setBlockData(solid?Bukkit.createBlockData(BUTTON):Material.AIR.createBlockData(),false);
        }
        void dock(){
            gate(other(level),true);
            cabin(other(level),false);
            cabin(level,true);
            gate(level,false);
            board.getObjective("mtg.match").getScore(key).setScore(level);
        }
        void sound(Sound sound,float pitch){
            world.playSound(new Location(world,x+.5,level+1,56.5),sound,.85f,pitch);
        }
        void request(Player caller,int target){
            boolean zh=caller.locale().getLanguage().equals("zh");
            caller.playSound(caller.getLocation(),Sound.BLOCK_STONE_BUTTON_CLICK_ON,.65f,1);
            if(moving()||target==level){
                caller.sendActionBar(Component.text(moving()?(zh?"运行中":"In transit"):(zh?"客梯已到站":"Already here"),AQUA));
                return;
            }
            for(Player p:world.getPlayers()){
                if(p.isDead()||p.getGameMode()==GameMode.SPECTATOR||p.getY()<level-.1||p.getY()>=level+4)continue;
                if(Math.abs(p.getX()-x-.5)<1.81&&Math.abs(p.getZ()-53.5)<.81){
                    caller.sendActionBar(Component.text(zh?"请让开梯门后再按":"Clear the doorway and retry",GOLD));
                    p.sendActionBar(Component.text(p.locale().getLanguage().equals("zh")?"请让开梯门":"Please clear the door",GOLD));
                    return;
                }
            }
            for(Player p:world.getPlayers()){
                if(!p.isDead()&&p.getGameMode()!=GameMode.SPECTATOR&&inCar(p)&&
                        p.getY()>=level-.1&&p.getY()<level+4)riders.add(p.getUniqueId());
            }
            gate(level,true);
            sound(Sound.BLOCK_IRON_DOOR_CLOSE,.9f);
            if(displays.keySet().stream().anyMatch(d->!d.isValid()))createDisplays();
            elapsed=0;
        }
        void createDisplays(){
            displays.keySet().forEach(Entity::remove);
            displays.clear();
            for(Part part:parts)addPart(part.dx,part.dy,part.z,part.type.createBlockData());
            addPart(0,1,58,Bukkit.createBlockData(BUTTON));
        }
        void addPart(int dx,int dy,int z,BlockData data){
            displays.put(world.spawn(new Location(world,x+dx,ANCHOR+dy,z),BlockDisplay.class,d->{
                d.setPersistent(false);d.setInvulnerable(true);
                d.setBlock(Material.AIR.createBlockData());
                pose(d,level);
                d.addScoreboardTag("mt.lift_car");
            }),data);
        }
        void pose(BlockDisplay d,int floor){
            var tr=d.getTransformation();
            tr.getTranslation().set(0,floor-ANCHOR,0);
            d.setTransformation(tr);
        }
        void tick(){
            if(!moving())return;
            if(elapsed==0){
                cabin(level,false);
                displays.forEach((d,data)->{
                    d.setBlock(data);
                    d.setInterpolationDuration(TIME);
                    d.setInterpolationDelay(0);
                    pose(d,other(level));
                });
            }
            if(elapsed%7==0)sound(Sound.BLOCK_CHAIN_STEP,.85f);
            if(++elapsed>=TIME){finish();return;}
            double y=level+(other(level)-level)*elapsed/(double)TIME;
            riders.removeIf(id->{
                Player p=Bukkit.getPlayer(id);
                if(p==null||p.isDead()||p.getWorld()!=world||!inCar(p)||p.getY()<138||p.getY()>154)return true;
                ride(p,y,false);
                return false;
            });
        }
        // Keep client-side vertical motion smooth. Correct large drift and align feet at the landing.
        void ride(Player p,double y,boolean land){
            var loc=p.getLocation();
            double error=y-loc.getY();
            if(land||Math.abs(error)>.85){
                loc.setY(y);
                p.teleport(loc);
            }
            double speed=(other(level)-level)/(double)TIME;
            p.setVelocity(new Vector(0,land?0:Math.clamp(speed+.25*(error-speed),-.54,.54),0));
            p.setFallDistance(0);
        }
        void finish(){
            for(UUID id:riders){
                Player p=Bukkit.getPlayer(id);
                if(p!=null&&!p.isDead()&&p.getWorld()==world&&inCar(p)&&p.getY()>=138&&p.getY()<=154)
                    ride(p,other(level),true);
            }
            riders.clear();
            level=other(level);
            dock();
            // AIR hides the parked car without removing it from client tracking.
            for(BlockDisplay d:displays.keySet()){
                d.setInterpolationDuration(0);
                d.setBlock(Material.AIR.createBlockData());
            }
            elapsed=-1;
            sound(Sound.BLOCK_NOTE_BLOCK_CHIME,level==UPPER?1.5f:1);
            sound(Sound.BLOCK_IRON_DOOR_OPEN,1);
        }
        void close(){
            if(moving())finish();
            displays.keySet().forEach(Entity::remove);
            displays.clear();
            world.removePluginChunkTicket(x>>4,3,plugin);
        }
    }
}

