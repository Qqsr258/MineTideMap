package net.minetide.shop;

import java.io.IOException;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.*;
import net.minecraft.nbt.*;
import net.minecraft.resources.ResourceLocation;
import org.bukkit.*;
import org.bukkit.block.Block;
import org.bukkit.craftbukkit.CraftWorld;
import org.bukkit.block.BlockState;
import org.bukkit.block.data.Openable;
import org.bukkit.block.data.Powerable;
import org.bukkit.craftbukkit.CraftServer;
import org.bukkit.event.*;
import org.bukkit.event.block.*;
import org.bukkit.event.player.PlayerInteractEvent;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.scoreboard.Scoreboard;

/** One physical mine per dimension. Only the selected mine holds chunk tickets.
 * Async workers read immutable files only. All tickets, score and world changes
 * happen on the server thread, including completion of superseded requests. */
final class ArenaDistricts implements Listener {
    static final String[] NAMES={"","classic","shaft","fungus","reactor","cryolab","collider"};
    static World world(int id){return Objects.requireNonNull(Bukkit.getWorld(NamespacedKey.fromString("mtarena:"+NAMES[id])),NAMES[id]);}
    static boolean arena(World w){return "mtarena".equals(w.getKey().getNamespace());}
    private final JavaPlugin plugin;
    private final Scoreboard board;
    private final Path folder;
    private final Map<Integer,CompletableFuture<CompoundTag>> tables=new HashMap<>();
    private final Map<Location,BlockState> changes=new LinkedHashMap<>();
    private final Queue<CompletableFuture<Chunk>> loading=new ArrayDeque<>();
    private int selected,issued,held,bound,delay;
    private long started;
    private boolean failed,verified;
    private ArenaBlocks recovery;
    private int section,offset;
    private static final int[][] ENTRY={{},{40,24},{41,115},{55,140},{15,16},{11,63},{63,12}};
    private World mine;

    ArenaDistricts(JavaPlugin plugin,Scoreboard board,Path folder){
        this.plugin=plugin;this.board=board;this.folder=folder;
        for(int id=1;id<=6;id++){
            World w=world(id);
            w.setGameRule(GameRule.SPAWN_CHUNK_RADIUS,0);
            w.setGameRule(GameRule.DO_MOB_SPAWNING,false);
            w.setGameRule(GameRule.DO_FIRE_TICK,false);
            w.setGameRule(GameRule.MOB_GRIEFING,false);
            w.setGameRule(GameRule.RANDOM_TICK_SPEED,0);
            w.setGameRule(GameRule.DO_WEATHER_CYCLE,false);
            w.setGameRule(GameRule.DO_DAYLIGHT_CYCLE,false);
            w.setGameRule(GameRule.DO_IMMEDIATE_RESPAWN,true);
            w.setGameRule(GameRule.KEEP_INVENTORY,true);
            w.setGameRule(GameRule.SEND_COMMAND_FEEDBACK,false);
            w.setGameRule(GameRule.ANNOUNCE_ADVANCEMENTS,false);
            w.setGameRule(GameRule.COMMAND_BLOCK_OUTPUT,false);
            w.setTime(6000);
        }
        Bukkit.getPluginManager().registerEvents(this,plugin);
        Bukkit.getScheduler().runTaskTimer(plugin,this::tick,1,1);
    }
    private int score(String name,String key){
        var obj=board.getObjective(name);
        return obj==null?0:obj.getScore(key).getScore();
    }
    private void signal(String key,int value){board.getObjective("mt.edit").getScore(key).setScore(value);}
    private CompletableFuture<CompoundTag> read(int id){
        if(id==3)return CompletableFuture.completedFuture(new CompoundTag());
        return CompletableFuture.supplyAsync(()->{
            try{
                var tag=NbtIo.readCompressed(folder.resolve("field-"+NAMES[id]+".nbt"),NbtAccounter.create(256L<<20));
                if(tag.getCompound("field_columns").getCompound("current").isEmpty() || tag.getCompound("field_policy").isEmpty())
                    throw new IOException("Incomplete navigation data for "+NAMES[id]);
                return tag;
            }catch(IOException ex){throw new CompletionException(ex);}
        });
    }
    private void bind(int id){
        if(bound==id)return;
        var fields=tables.get(id).join();
        var storage=((CraftServer)Bukkit.getServer()).getServer().getCommandStorage();
        for(String key:List.of("field_columns","field_pool","field_exits","field_policy"))
            storage.set(ResourceLocation.fromNamespaceAndPath("mttide",key),fields.getCompound(key));
        bound=id;
    }
    private void select(int id){
        if(mine!=null)mine.removePluginChunkTickets(plugin);
        loading.clear();
        selected=id;mine=world(id);
        issued=held=0;failed=false;verified=false;
        recovery=null;section=offset=0;
        tables.computeIfAbsent(id,this::read);
    }
    private int side(){return selected==3?10:8;}
    boolean ready(int id){return id==selected && verified && !failed;}
    private boolean warm() throws IOException{
        int width=side();
        for(int i=0;i<8 && issued<width*width && loading.size()<24;i++,issued++)
            loading.add(mine.getChunkAtAsync(issued%width,issued/width,true));
        for(int i=0;i<8 && !loading.isEmpty() && loading.peek().isDone();i++){
            Chunk c=loading.remove().join();
            if(c==null || c.getWorld()!=mine)throw new IllegalStateException("Invalid arena chunk");
            mine.addPluginChunkTicket(c.getX(),c.getZ(),plugin);
            held++;
        }
        if(held<width*width || !tables.get(selected).isDone())return false;
        if(verified && score("mt.edit","#repair")==0)return true;
        int[] entry=ENTRY[selected];
        if(recovery==null && (score("mt.edit","#repair")==1 || mine.getHighestBlockYAt(entry[0],entry[1])<32)){
            // Only a missing region, an interrupted round or explicit recovery may
            // reconstruct terrain. Never scan a whole mine during a normal start.
            var level=((CraftWorld)mine).getHandle();
            String file=selected==2?"frozen":NAMES[selected];
            recovery=ArenaBlocks.read(folder.resolve(file+".nbt"),level);
            verified=false;
            section=offset=0;
            plugin.getLogger().warning("Restoring "+file+" from its terrain snapshot");
        }
        if(recovery!=null){
            var level=((CraftWorld)mine).getHandle();
            long until=System.nanoTime()+3_000_000;
            do {
                offset=recovery.restore(level,section,offset,until,false);
                if(offset==recovery.size(section)){section++;offset=0;}
            }while(section<recovery.count() && System.nanoTime()<until);
            if(section<recovery.count())return false;
            recovery=null;
            signal("#repair",0);
        }
        verified=true;
        return true;
    }
    private void tick(){
        int phase=score("mtg.match","#phase"),build=score("mt.maps","#build");
        int active=score("mt.maps","#active"),op=score("mtg.match","#op");
        int target=build>0?build:active;
        if(phase==0 && build==0 && score("mt.edit","#lock")==0){
            int choice=score("mt.maps","#choice");
            if(choice>=1 && choice<=7 && choice!=3)target=choice>3?choice-1:choice;
        }
        if(target<1 || target>6)return;
        if(failed && selected==target){
            if(build!=0)signal("#ready",-1);
            return;
        }
        try{
            if(target!=selected)select(target);
            if(build==0)started=0;
            else if(started==0)started=System.nanoTime();

            if(phase==0 && ++delay<2)return;
            delay=0;
            if(!warm())return;
            if(build!=0 && score("mt.edit","#ready")==0){
                bind(build);
                for(var e:mine.getEntitiesByClass(org.bukkit.entity.Villager.class))
                    if(e.getScoreboardTags().contains("mtn.station"))e.remove();
                signal("#ready",1);
                plugin.getLogger().info("Mine ready "+NAMES[build]+" in "+(System.nanoTime()-started)/1_000_000+" ms, "+held+" tickets");
            }
            if(phase==1 && bound!=active)bind(active);
            if((phase==2 || phase==3) && op==2 && score("mt.edit","#clean")==0){
                long until=System.nanoTime()+1_500_000;
                var it=changes.values().iterator();
                while(it.hasNext()){
                    it.next().update(true,false);
                    it.remove();
                    if(System.nanoTime()>=until)return;
                }
                // Villagers are recreated with stable IDs. Retire them before
                // dropping tickets so a later chunk load cannot duplicate them.
                for(var e:mine.getEntitiesByClass(org.bukkit.entity.Villager.class))
                    if(e.getScoreboardTags().contains("mtn.station"))e.remove();
                signal("#clean",1);
            }
        }catch(Exception ex){
            failed=true;
            plugin.getLogger().log(java.util.logging.Level.SEVERE,"Mine preparation failed: "+NAMES[target],ex);
            if(build>0)signal("#ready",-1);
            tables.remove(target);

        }
    }
    private boolean playing(Block block){
        return block!=null && block.getWorld()==mine && score("mtg.match","#phase")==1;
    }
    private void remember(Block b){if(playing(b))changes.computeIfAbsent(b.getLocation(),key->b.getState());}
    @EventHandler(priority=EventPriority.MONITOR,ignoreCancelled=true)
    public void broken(BlockBreakEvent e){remember(e.getBlock());}
    @EventHandler(priority=EventPriority.MONITOR,ignoreCancelled=true)
    public void placed(BlockPlaceEvent e){
        if(playing(e.getBlock()))changes.putIfAbsent(e.getBlock().getLocation(),e.getBlockReplacedState());
    }
    @EventHandler(priority=EventPriority.MONITOR,ignoreCancelled=true)
    public void interact(PlayerInteractEvent e){
        Block b=e.getClickedBlock();
        if(!playing(b))return;
        var data=b.getBlockData();
        if(data instanceof Openable || data instanceof Powerable){
            remember(b);
            if(data instanceof org.bukkit.block.data.type.Door door)
                remember(b.getRelative(0,door.getHalf()==org.bukkit.block.data.Bisected.Half.TOP?-1:1,0));
        }
    }
}
