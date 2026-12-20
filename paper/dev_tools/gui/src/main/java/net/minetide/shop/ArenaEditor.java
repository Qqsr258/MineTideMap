package net.minetide.shop;

import java.io.IOException;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.CompletionException;
import net.minecraft.server.level.ServerLevel;
import org.bukkit.*;
import org.bukkit.command.*;
import org.bukkit.craftbukkit.CraftWorld;
import org.bukkit.entity.Player;
import org.bukkit.event.*;
import org.bukkit.event.player.*;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.scoreboard.*;

final class ArenaEditor implements Listener, CommandExecutor, TabCompleter {
    private final JavaPlugin plugin;
    private final World world;
    private final ServerLevel level;
    private final Scoreboard board;
    private final Path folder, journal;
    private final ArenaBlocks[] templates = new ArenaBlocks[5];
    private Objective edit;
    private UUID owner;
    private int map, captured, lastMap, lastTile = -1, offset;
    private ArenaBlocks staging;
    private CompletableFuture<Path> writing;
    private boolean retryRequired;

    ArenaEditor(JavaPlugin plugin) throws IOException {
        this.plugin = plugin;
        world = Bukkit.getWorlds().getFirst();
        level = ((CraftWorld)world).getHandle();
        board = Bukkit.getScoreboardManager().getMainScoreboard();
        folder = world.getWorldFolder().toPath().resolve("minetide-templates");
        journal = folder.resolve("editing.txt");
        Files.createDirectories(folder);
        for (int id = 1; id <= 3; id++)
            if (Files.exists(file(id))) templates[id] = ArenaBlocks.read(file(id),level);
        if (Files.exists(journal)) {
            var lines = Files.readAllLines(journal);
            owner = UUID.fromString(lines.get(0));
            map = Integer.parseInt(lines.get(1));
            if (map < 1 || map > 3) throw new IOException("Invalid editor journal");
        }
        edit = board.getObjective("mt.edit");
        if (edit == null) edit = board.registerNewObjective("mt.edit", Criteria.DUMMY, "MineTide editor");
        templates[4]=ArenaBlocks.blankRim();
        set("#fungus",templates[3]==null?0:1);
        set("#classic", templates[1] == null ? 0 : 1);
        set("#shaft", templates[2] == null ? 0 : 1);
        set("#lock", owner == null ? 0 : 1);
        set("#restore",0);
        PluginCommand cmd = Objects.requireNonNull(plugin.getCommand("mtedit"));
        cmd.setExecutor(this);
        cmd.setTabCompleter(this);
        Bukkit.getPluginManager().registerEvents(this,plugin);
        Bukkit.getScheduler().runTaskTimer(plugin,this::tick,1,1);
        // Start read-only chunk requests before the first lobby can choose a map.
        // No generation or persistent tickets. Normal arena/claim still owns the round.
        Bukkit.getScheduler().runTask(plugin, () -> {
            if (owner != null || score("mtg.match","#phase") != 0) return;
            for (int z=0; z<10; z++) for (int x=0; x<10; x++)
                if (!world.isChunkLoaded(x,z)) world.getChunkAtAsync(x,z,false);
        });
    }
    private Path file(int id) { return folder.resolve(id == 1 ? "classic.nbt" : id == 2 ? "frozen.nbt" : "fungus.nbt"); }
    private int score(String objective,String who) {
        Objective o = board.getObjective(objective);
        return o == null ? 0 : o.getScore(who).getScore();
    }
    private void set(String who,int value) { edit.getScore(who).setScore(value); }
    private void run(Player p,String function) {
        Bukkit.dispatchCommand(Bukkit.getConsoleSender(),"minecraft:execute as "+p.getUniqueId()+" at @s run function "+function);
    }
    private void say(Player p,String zh,String en) {
        if(p!=null) p.sendMessage(p.locale().getLanguage().equals("zh") ? zh : en);
    }
    @Override public List<String> onTabComplete(CommandSender sender,Command cmd,String alias,String[] args) {
        return args.length==1 && "done".startsWith(args[0].toLowerCase(Locale.ROOT)) ? List.of("done") : List.of();
    }
    @Override public boolean onCommand(CommandSender sender, Command cmd,String label,String[] args) {
        if(!(sender instanceof Player p)) { sender.sendMessage("Use /mtedit in game."); return true; }
        if(args.length==0) begin(p);
        else if(args.length==1 && args[0].equalsIgnoreCase("done")) finish(p);
        else say(p,"用法：/mtedit 或 /mtedit done","Usage: /mtedit or /mtedit done");
        return true;
    }
    private void begin(Player p) {
        if(owner!=null) {
            if(owner.equals(p.getUniqueId())) say(p,"正在编辑或保存。用 /mtedit done 完成。","Your edit is active. Use /mtedit done to finish.");
            else say(p,"另一位玩家正在编辑或保存地图。","Another player is editing or saving the arena.");
            return;
        }
        if(!(p.hasPermission("minetide.edit") || p.getGameMode()==GameMode.CREATIVE || p.getScoreboardTags().contains("mtg.was_creative"))) {
            say(p,"需要创造编辑权限。","Creative editor access is required.");return;
        }
        int active=score("mt.maps","#active");
        if(p.getWorld()!=world || (active<1 || active>3) || score("mtg.match","#phase")!=0 || score("mt.maps","#build")!=0) {
            say(p,"请在主世界等待对局和地图加载结束后再编辑。","Edit in the overworld while the arena is idle.");return;
        }
        try {
            Path tmp=folder.resolve("editing.tmp");
            Files.writeString(tmp,p.getUniqueId()+"\n"+active+"\n");
            Files.move(tmp,journal,StandardCopyOption.ATOMIC_MOVE,StandardCopyOption.REPLACE_EXISTING);
        } catch(IOException ex) { error(p,ex);return; }
        owner=p.getUniqueId();map=active;retryRequired=false;set("#lock",1);
        p.addScoreboardTag("mtg.member");p.addScoreboardTag("mtg.was_creative");
        run(p,"mtgame:maps/"+(map==1?"classic":map==2?"shaft":"fungus")+"/lobby/editor_exit");
        p.addScoreboardTag("mtedit.editor");
        say(p,"已进入"+(map==1?"经典矿井":map==2?"冰冻矿井":"巨蕈深窟")+"编辑。用 /mtedit done 保存并回大厅。",
            "Editing "+(map==1?"Classic Mine":map==2?"Frozen Mine":"Giant Fungal Cavern")+". Use /mtedit done to save and return.");
    }
    private void finish(Player p) {
        if(owner==null || (p!=null && !owner.equals(p.getUniqueId()))) {
            say(p,"你没有正在进行的编辑。","You have no active edit.");return;
        }
        if(staging!=null) { say(p,"正在保存地图。","Saving the arena.");return; }
        if(score("mt.maps","#active")!=map || score("mt.maps","#build")!=0 || score("mtg.match","#phase")!=0) {
            retryRequired=true;
            say(p,"当前地图状态已改变，未覆盖模板。","The arena state changed. The template was not overwritten.");return;
        }
        retryRequired=false;staging=new ArenaBlocks(map==3);captured=0;
        if(p!=null) p.setGameMode(GameMode.SPECTATOR);
        say(p,"正在保存当前地图模板……","Saving the current arena template…");
    }
    @EventHandler public void quit(PlayerQuitEvent ev) {
        Player p=ev.getPlayer();
        if(p.getUniqueId().equals(owner) && staging==null) finish(p);
    }
    private void error(Player p,Exception ex) {
        plugin.getLogger().log(java.util.logging.Level.SEVERE,"MineTide arena editor",ex);
        say(p,"地图保存失败，编辑仍保留，可用 /mtedit done 重试。","Save failed. Your edit is retained. Retry with /mtedit done.");
    }
    private void lobby(Player p) {
        p.removeScoreboardTag("mtedit.editor");
        p.setGameMode(GameMode.CREATIVE);
        run(p,"mtgame:lobby/enroll");
    }
    private void tick() {
        for(Player p:Bukkit.getOnlinePlayers()) {
            int request=edit.getScore(p.getName()).getScore();
            if(request!=0) {
                set(p.getName(),0);
                if(request==1) begin(p);
                if(request==2) finish(p);
            }
            if(p.getScoreboardTags().contains("mtedit.editor") && !p.getUniqueId().equals(owner)) lobby(p);
        }
        if(owner!=null) {
            Player p=Bukkit.getPlayer(owner);
            if(staging==null && p==null && !retryRequired) finish(null);
            if(staging!=null) advanceSave(p);
        }
        int target=edit.getScore("#restore").getScore();
        if(target!=0) {
            set("#restore",0);
            advanceRestore(target);
        } else {lastTile=-1;offset=0;}
    }
    private void advanceSave(Player p) {
        try {
            if(writing==null) {
                long until=System.nanoTime()+3_000_000;
                do {staging.capture(level,captured++);}
                while(captured<staging.count() && System.nanoTime()<until);
                if(captured<staging.count()) return;
                ArenaBlocks snapshot=staging;
                Path tmp=folder.resolve("capture-"+UUID.randomUUID()+".tmp");
                writing=CompletableFuture.supplyAsync(()->{
                    try {snapshot.save(tmp);return tmp;}
                    catch(IOException ex) {try {Files.deleteIfExists(tmp);} catch(IOException ignored) {} throw new CompletionException(ex);}
                });
                return;
            }
            if(!writing.isDone()) return;
            Path tmp=writing.join();
            Files.move(tmp,file(map),StandardCopyOption.ATOMIC_MOVE,StandardCopyOption.REPLACE_EXISTING);
            templates[map]=staging;set(map==1?"#classic":map==2?"#shaft":"#fungus",1);
            Files.deleteIfExists(journal);
            plugin.getLogger().info("Saved "+file(map).getFileName()+" for editor "+owner);
            owner=null;staging=null;writing=null;set("#lock",0);
            if(p!=null) {
                lobby(p);
                say(p,"已覆盖当前地图模板，重置或切回地图时生效。","Arena template saved for future resets and map switches.");
            }
        } catch(Exception ex) {
            error(p,ex);staging=null;writing=null;retryRequired=true;
            if(p!=null) p.setGameMode(GameMode.CREATIVE);
        }
    }
    private CompletableFuture<Integer> lighting;
    private void lightArena() {
        // The old map is still active while its fringe is being erased. Relight
        // those chunks too. Paper owns the lighting thread and the light packets.
        int side=score("mt.maps","#wide")==1 ? 10 : 8;
        var chunks=new ArrayList<net.minecraft.world.level.ChunkPos>(side*side);
        for(int z=0;z<side;z++) for(int x=0;x<side;x++)
            chunks.add(new net.minecraft.world.level.ChunkPos(x,z));
        var done=new CompletableFuture<Integer>();
        level.getChunkSource().getLightEngine().starlight$serverRelightChunks(chunks, ignored->{}, done::complete);
        lighting=done;
    }

    private void advanceRestore(int target) {
        int i=score("mtg.match","#part");
        if(target<1 || target>4 || templates[target]==null || i<0 || i>=templates[target].count()) return;
        if(lighting!=null) {
            if(!lighting.isDone()) return;
            lighting=null;
            board.getObjective("mtg.match").getScore("#part").setScore(templates[target].count());
            return;
        }
        if(lastMap!=target || lastTile!=i) offset=0;
        // Switches rewrite most blocks while players are still in the lobby.
        // Leave room for movement, lighting and packet delivery during the descent.
        boolean switching=score("mt.maps","#build")!=0;
        boolean descending=switching && score("mtg.match","#phase")==3
                && score("mtg.match","#op")==1 && score("mtg.match","#countdown")>0;
        long until=System.nanoTime()+(descending ? 18_000_000L : switching ? 35_000_000L : 12_000_000L);
        do {
            if(target==4 && templates[target].shared(i)){i++;offset=0;continue;}
            ArenaBlocks template=templates[target];
            offset=template.restore(level,i,offset,until,switching);
            if(offset==template.size(i)) {
                if(switching && template.endsChunk(i)) template.finishChunk(level,i);
                i++;
                offset=0;
            }
        } while(i<templates[target].count() && System.nanoTime()<until);
        lastTile=i;lastMap=target;
        // Keep the commit marker below completion until all light work has finished.
        if(switching && target!=4 && i==templates[target].count()) {
            lightArena();
            i--;
        }
        board.getObjective("mtg.match").getScore("#part").setScore(i);
    }
    void close() {
        if(writing!=null) {
            try {Files.deleteIfExists(writing.join());}
            catch(Exception ex) {plugin.getLogger().warning("Editor capture will resume from the saved world on startup.");}
        }
    }
}
