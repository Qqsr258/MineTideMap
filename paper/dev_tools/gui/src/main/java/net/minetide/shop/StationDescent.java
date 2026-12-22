package net.minetide.shop;

import java.util.*;
import org.bukkit.*;
import org.bukkit.block.data.BlockData;
import org.bukkit.entity.*;
import org.bukkit.event.*;
import org.bukkit.event.entity.EntityDamageEvent;
import org.bukkit.event.player.*;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.util.Vector;

/** The match score is the only clock. A slow map switch can extend the stop, never the ride. */
final class StationDescent implements Listener {
    private static final int TOP=140, BOTTOM=130, TRAVEL=80;
    private static final double STEP=(TOP-BOTTOM)/(double)TRAVEL;
    private final JavaPlugin plugin;
    private final StationHub hub;
    private final org.bukkit.scoreboard.Scoreboard board=Bukkit.getScoreboardManager().getMainScoreboard();
    private final World world=Bukkit.getWorlds().getFirst();
    private final List<Hoist> hoists=List.of(new Hoist(36,"mt_north",Material.CYAN_CONCRETE),
                                             new Hoist(64,"mt_east",Material.ORANGE_CONCRETE));
    private final Map<UUID,Hoist> riders=new HashMap<>();
    private boolean installed,active;
    private double height=TOP;

    StationDescent(JavaPlugin plugin,StationHub hub){
        this.plugin=plugin;
        this.hub=hub;
        Bukkit.getScheduler().runTaskLater(plugin,this::install,10);
    }
    private void install(){
        if(hub.setting("room")!=2)return;
        for(Hoist h:hoists)if(!h.recognized()){
            plugin.getLogger().warning("Departure deck missing or modified, keeping static countdown");
            return;
        }
        for(int cx=2;cx<=4;cx++)world.addPluginChunkTicket(cx,0,plugin);
        for(Hoist h:hoists)h.install();
        installed=true;
        Bukkit.getPluginManager().registerEvents(this,plugin);
        Bukkit.getScheduler().runTaskTimer(plugin,this::tick,1,1);
        plugin.getLogger().info("Departure hoists ready (20 + 80 ticks)");
    }

    private record Tile(int x,int z,BlockData deck,BlockDisplay model){}
    private final class Hoist {
        final int x;
        final String team;
        final Material stripe;
        final List<Tile> tiles=new ArrayList<>();
        boolean open,landed;
        Hoist(int x,String team,Material stripe){this.x=x;this.team=team;this.stripe=stripe;}
        boolean recognized(){
            for(int dx=-3;dx<=3;dx++)for(int z=2;z<=7;z++){
                var type=world.getBlockAt(x+dx,TOP-1,z).getType();
                if(!type.isAir()&&type!=Material.WAXED_CUT_COPPER&&type!=Material.WAXED_EXPOSED_COPPER_GRATE)return false;
            }
            return world.getBlockAt(x,TOP-1,8).getType()==Material.POLISHED_BLACKSTONE;
        }
        void install(){
            // The lobby sits above the maps' Y=127 cap. Only cut the two service voids.
            if(world.getBlockAt(x,BOTTOM-2,4).getType()!=Material.CHISELED_COPPER){
                for(int dx=-4;dx<=4;dx++)for(int z=1;z<=8;z++){
                    boolean side=Math.abs(dx)==4, end=z==1||z==8;
                    boolean rail=side?(z==3||z==6):Math.abs(dx)==2;
                    for(int y=BOTTOM-2;y<TOP-1;y++){
                        Material b=Material.AIR;
                        if(y==BOTTOM-2)b=Material.DEEPSLATE_TILES;
                        else if(side||end){
                            b=y%4==1?Material.POLISHED_TUFF:Material.DEEPSLATE_BRICKS;
                            if(rail)b=y%4==1?Material.OCHRE_FROGLIGHT:Material.WAXED_CUT_COPPER;
                            else if(y==131||y==136)b=stripe;
                            if(side&&end)b=Material.POLISHED_BLACKSTONE;
                        }else if(y==BOTTOM-1)b=deck(dx);
                        set(dx,y,z,b);
                    }
                }
                set(0,BOTTOM-2,4,Material.CHISELED_COPPER);
            }
            for(int dx=-3;dx<=3;dx++)for(int z=2;z<=7;z++){
                // Restore a missing top floor after a shutdown during descent.
                var b=world.getBlockAt(x+dx,TOP-1,z);
                if(b.isEmpty())b.setType(deck(dx),false);
                BlockDisplay d=world.spawn(new Location(world,x+dx,TOP-2,z),BlockDisplay.class,display->{
                    display.setPersistent(false);
                    display.setInvulnerable(true);
                    display.addScoreboardTag("mt.depart");
                    pose(display,TOP,0);
                });
                tiles.add(new Tile(x+dx,z,b.getBlockData(),d));
            }
        }
        Material deck(int dx){
            return dx%2==0?Material.WAXED_EXPOSED_COPPER_GRATE:Material.WAXED_CUT_COPPER;
        }
        void set(int dx,int y,int z,Material type){
            var b=world.getBlockAt(x+dx,y,z);
            if(b.getType()!=type)b.setType(type,false);
        }
        void start(int left){
            open=true;
            for(Tile tile:tiles){
                world.getBlockAt(tile.x,TOP-1,tile.z).setType(Material.AIR,false);
                tile.model.setBlock(tile.deck);
                pose(tile.model,(float)(TOP-STEP*4),4);
            }
        }
        void land(){
            // The real copper floor at the bottom takes over without overlapping faces.
            for(Tile tile:tiles)tile.model.setBlock(Material.AIR.createBlockData());
            landed=true;
        }
        void reset(){
            for(Tile tile:tiles){
                world.getBlockAt(tile.x,TOP-1,tile.z).setBlockData(tile.deck,false);
                tile.model.setBlock(Material.AIR.createBlockData());
                pose(tile.model,TOP,0);
            }
            open=false;landed=false;
        }
        boolean inside(Location l){
            return l.getWorld()==world&&l.getX()>=x-3&&l.getX()<x+4&&l.getZ()>=2&&l.getZ()<8
                && l.getY()>=BOTTOM-1&&l.getY()<TOP+3;
        }
        Location exit(){return new Location(world,x+.5,TOP,9.5,0,0);}
    }
    private static void pose(BlockDisplay d,float floor,int duration){
        var tr=d.getTransformation();
        tr.getTranslation().set(0,floor-TOP+1,0);
        d.setInterpolationDuration(duration);
        d.setInterpolationDelay(0);
        d.setTransformation(tr);
    }

    private void tick(){
        if(hub.setting("departed")!=1||hub.setting("phase")!=3||hub.setting("op")!=1){
            if(active)reset();
            return;
        }
        int left=Math.clamp(hub.setting("countdown"),0,100);
        if(active&&left>TRAVEL&&height<TOP)reset();
        active=true;
        height=TOP-(TRAVEL-Math.min(TRAVEL,left))*STEP;
        for(Hoist h:hoists){
            // Four-tick keyframes keep the client on the same clock as the riders.
            if(h.open && left>0 && left<=TRAVEL && left%4==0){
                float next=(float)(height-STEP*4);
                for(Tile tile:h.tiles)pose(tile.model,next,4);
            }
            if(left==0&&h.open&&!h.landed)h.land();
        }
        for(Player p:world.getPlayers()){
            var tags=p.getScoreboardTags();
            var team=board.getEntryTeam(p.getName());
            Hoist car=null;
            if(tags.contains("mtg.member")&&tags.contains("mtg.play")&&!tags.contains("mtg.watch")&&team!=null&&!p.isDead()){
                for(Hoist h:hoists)if(h.team.equals(team.getName()))car=h;
            }
            if(car==null){
                riders.remove(p.getUniqueId());
                for(Hoist h:hoists)if(h.inside(p.getLocation())&&(h.open||riders.containsValue(h)))p.teleport(h.exit());
                continue;
            }
            if(riders.put(p.getUniqueId(),car)!=car){
                p.closeInventory();
                p.leaveVehicle();
                p.setVelocity(new Vector());
                if(!car.inside(p.getLocation()))p.teleport(new Location(world,car.x+.5,height,5.5,0,0));
            }
            if(left<=TRAVEL&&!car.open){car.start(left);if(left==0)car.land();}
            ride(p,car,left);
        }
    }
    private void ride(Player p,Hoist car,int left){
        var loc=p.getLocation();
        double error=height-loc.getY();
        if(!car.inside(loc)||Math.abs(error)>.8){
            loc.set(car.x+.5,height,5.5);
            p.teleport(loc);
            error=0;
        }
        if(left>0&&left<=TRAVEL){
            var velocity=p.getVelocity();
            velocity.setY(Math.clamp(-STEP+error*.28,-.36,.08));
            p.setVelocity(velocity);
            if(left%10==0)p.playSound(p,Sound.BLOCK_CHAIN_STEP,.6f,.75f);
        }else if(left==0&&Math.abs(error)>.03){
            loc.setY(BOTTOM);p.teleport(loc);
            p.setVelocity(new Vector());
        }
        p.setFallDistance(0);
    }

    @EventHandler(ignoreCancelled=true) public void move(PlayerMoveEvent event){
        if(!active||event instanceof PlayerTeleportEvent||!event.hasChangedPosition())return;
        Player p=event.getPlayer();
        var to=event.getTo();
        Hoist h=riders.get(p.getUniqueId());
        if(h==null){
            for(Hoist other:hoists)if(other.open&&other.inside(to))event.setCancelled(true);
            return;
        }
        if(hub.setting("departed")!=1||hub.setting("phase")!=3||hub.setting("op")!=1)return;
        double x=Math.clamp(to.getX(),h.x-2.65,h.x+3.65);
        double z=Math.clamp(to.getZ(),2.35,7.65);
        if(x!=to.getX()||z!=to.getZ()||Math.abs(to.getY()-height)>.65){
            to.set(x,height,z);
            event.setTo(to);
        }
    }
    @EventHandler public void jump(com.destroystokyo.paper.event.player.PlayerJumpEvent event){
        if(riders.containsKey(event.getPlayer().getUniqueId())&&hub.setting("phase")==3)event.setCancelled(true);
    }
    @EventHandler public void damage(EntityDamageEvent event){
        if(event.getEntity() instanceof Player p&&riders.containsKey(p.getUniqueId())&&hub.setting("phase")==3)
            event.setCancelled(true);
    }
    @EventHandler public void quit(PlayerQuitEvent event){riders.remove(event.getPlayer().getUniqueId());}
    private void reset(){
        active=false;
        for(Player p:world.getPlayers())for(Hoist h:hoists){
            if(h.inside(p.getLocation())&&(p.getY()<TOP||riders.containsKey(p.getUniqueId()))){
                p.teleport(h.exit());p.setVelocity(new Vector());p.setFallDistance(0);
            }
        }
        riders.clear();
        for(Hoist h:hoists)if(h.open)h.reset();
        height=TOP;
    }
    void close(){
        if(!installed)return;
        if(active)reset();
        for(Hoist h:hoists)for(Tile t:h.tiles)t.model.remove();
        for(int cx=2;cx<=4;cx++)world.removePluginChunkTicket(cx,0,plugin);
    }
}
