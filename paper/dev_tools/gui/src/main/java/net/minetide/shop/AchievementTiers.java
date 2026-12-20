package net.minetide.shop;

import com.google.gson.*;
import java.io.*;
import java.nio.file.*;
import java.time.Instant;
import java.util.*;
import net.kyori.adventure.text.Component;
import org.bukkit.Bukkit;
import org.bukkit.Sound;
import org.bukkit.entity.Player;
import org.bukkit.event.*;
import org.bukkit.event.player.*;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.scoreboard.Scoreboard;

import static net.kyori.adventure.text.format.NamedTextColor.*;

/** UUID-owned MineTide records. Vanilla files are read only when importing legacy players. */
final class AchievementTiers implements Listener {
    private static final String SIGNAL="mtach.earn.";
    private static final Gson JSON=new GsonBuilder().setPrettyPrinting().create();
    private record Track(String id,String score,int scale,String flag){}
    private static final List<Track> TRACKS=List.of(
        new Track("battle_hardened","mtach.dmg",1000,"mtach.ui_dmg"),
        new Track("smiths_regular","mtach.smith",1,"mtach.ui_smith"),
        new Track("tunnel_sweeper","mtach.swept",1,"mtach.ui_swept"),
        new Track("veteran_hauler","mtach.haul_total",1,"mtach.ui_haul"));
    private static final List<String> GUARDS=List.of("lost","precious_cargo","button_hunter");
    private static final class Record {
        Map<String,String> unlocked=new LinkedHashMap<>();
        Map<String,Integer> progress=new HashMap<>();
        transient boolean dirty;
    }
    private final Map<UUID,Record> online=new HashMap<>();
    private final Set<UUID> retained=new HashSet<>();
    private final Path folder;
    private final JavaPlugin plugin;
    private final Scoreboard board;

    AchievementTiers(JavaPlugin plugin,Scoreboard board){
        this.board=board;
        this.plugin=plugin;
        Path world=Bukkit.getWorlds().getFirst().getWorldFolder().toPath();
        folder=world.resolve("data/minetide/achievements");
        try{
            Files.createDirectories(folder);
            migrate(world.resolve("advancements"));
        }catch(IOException e){throw new UncheckedIOException("Cannot import MineTide achievements",e);}
        Bukkit.getPluginManager().registerEvents(this,plugin);
        Bukkit.getOnlinePlayers().forEach(this::load);
        Bukkit.getScheduler().runTaskTimer(plugin,()->online.forEach(this::save),100,100);
    }
    private Path path(UUID id){return folder.resolve(id+".json");}
    private void migrate(Path old) throws IOException {
        int count=0,earned=0;
        if(Files.isDirectory(old))try(var files=Files.newDirectoryStream(old,"*.json")){
            for(Path file:files){
                UUID uuid;
                try{uuid=UUID.fromString(file.getFileName().toString().replace(".json",""));}
                catch(IllegalArgumentException ignored){continue;}
                if(Files.exists(path(uuid)))continue;
                String input=Files.readString(file);
                if(!input.contains("\"mtach:"))continue;
                JsonObject history=JsonParser.parseString(input).getAsJsonObject();
                Record r=new Record();
                for(var a:AchievementBook.ALL){
                    var value=history.getAsJsonObject("mtach:"+a.id());
                    if(value==null)continue;
                    var criteria=value.getAsJsonObject("criteria");
                    if(value.has("done")&&value.get("done").getAsBoolean()){
                        String date=criteria.entrySet().stream().map(k->k.getValue().getAsString())
                            .max(String::compareTo).orElse("legacy");
                        r.unlocked.put(a.id(),date);
                    }
                    // First-generation saves have one pN per unit. Later saves store weighted bits.
                    if(a.goal()>1){
                        int n=0;
                        for(String key:criteria.keySet()){
                            if(key.startsWith("p"))n++;
                            else if(key.startsWith("w"))n+=Integer.parseInt(key.substring(key.indexOf('_')+1));
                        }
                        String base=a.id().replaceFirst("_iii?$","");
                        r.progress.merge(base,Math.min(a.goal(),n),Math::max);
                    }
                }
                if(!r.unlocked.isEmpty()||!r.progress.isEmpty()){
                    write(uuid,r);
                    earned+=r.unlocked.size();count++;
                }
            }
        }
        plugin.getLogger().info("MineTide journal ready: "+AchievementBook.ALL.size()+" entries, imported "+count+" players / "+earned+" awards");
    }
    private void write(UUID id,Record r) throws IOException{
        Path tmp=folder.resolve(id+".tmp");
        Files.writeString(tmp,JSON.toJson(r));
        try{Files.move(tmp,path(id),StandardCopyOption.REPLACE_EXISTING,StandardCopyOption.ATOMIC_MOVE);}
        catch(AtomicMoveNotSupportedException ex){Files.move(tmp,path(id),StandardCopyOption.REPLACE_EXISTING);}
        r.dirty=false;
    }
    private void save(UUID id,Record r){
        if(!r.dirty)return;
        try{write(id,r);}
        catch(IOException e){plugin.getLogger().severe("Cannot save journal "+id+" "+e.getMessage());}
    }
    private void load(Player p){
        UUID id=p.getUniqueId();
        Record r=online.get(id);
        if(r==null){
            try{r=Files.exists(path(id))?JSON.fromJson(Files.readString(path(id)),Record.class):new Record();}
            catch(IOException e){throw new UncheckedIOException(e);}
            online.put(id,r);
        }
        for(String key:GUARDS){
            if(r.unlocked.containsKey(key))p.addScoreboardTag("mtach.done."+key);
            else p.removeScoreboardTag("mtach.done."+key);
        }
        for(Track t:TRACKS){
            var objective=board.getObjective(t.score);
            if(objective==null)continue;
            int restored=r.progress.getOrDefault(t.id,0)*t.scale;
            var score=objective.getScore(p.getName());
            if(restored>score.getScore())score.setScore(restored);
        }
        p.addScoreboardTag("mtach.sync");
    }
    @EventHandler public void join(PlayerJoinEvent e){load(e.getPlayer());}
    @EventHandler public void quit(PlayerQuitEvent e){
        Player p=e.getPlayer();
        if(!online.containsKey(p.getUniqueId()))return;
        refresh(p);
        Record r=online.get(p.getUniqueId());
        save(p.getUniqueId(),r);
        if(!r.dirty&&!retained.contains(p.getUniqueId()))online.remove(p.getUniqueId());
    }
    void retain(UUID id){retained.add(id);}
    void release(){
        for(UUID id:retained){
            Record r=online.get(id);
            if(r==null)continue;
            save(id,r);
            if(Bukkit.getPlayer(id)==null&&!r.dirty)online.remove(id);
        }
        retained.clear();
    }
    int value(Player p,String key){return value(p.getUniqueId(),key);}
    int value(UUID id,String key){
        Record r=online.get(id);
        return r==null?0:r.progress.getOrDefault(key,0);
    }
    void set(UUID id,String key,int value){
        Record r=online.get(id);
        if(r==null||value==r.progress.getOrDefault(key,0))return;
        r.progress.put(key,value);
        r.dirty=true;
        for(var a:AchievementBook.ALL)
            if(a.goal()>1&&a.track().equals(key)&&value>=a.goal())award(id,a.id());
    }
    void award(UUID id,String key){
        Record r=online.get(id);
        if(r==null||r.unlocked.containsKey(key))return;
        var a=Objects.requireNonNull(AchievementBook.find(key),key);
        grant(Bukkit.getPlayer(id),r,a);
        save(id,r);
    }
    void close(){
        for(Player p:Bukkit.getOnlinePlayers())refresh(p);
        online.forEach(this::save);
    }
    static void signal(Player p,String key){p.addScoreboardTag(SIGNAL+key);}
    boolean done(Player p,String key){
        Record r=online.get(p.getUniqueId());
        return r!=null&&r.unlocked.containsKey(key);
    }
    static int total(Scoreboard board,Player p,String key){
        for(Track t:TRACKS)if(key.equals(t.id)||key.startsWith(t.id+"_")){
            var objective=board.getObjective(t.score);
            return objective==null?0:Math.max(0,objective.getScore(p.getName()).getScore())/t.scale;
        }
        return -1;
    }
    private void grant(Player p,Record r,AchievementBook.Entry a){
        if(r.unlocked.containsKey(a.id()))return;
        r.unlocked.put(a.id(),Instant.now().toString());
        r.dirty=true;
        if(p==null)return;
        if(GUARDS.contains(a.id()))p.addScoreboardTag("mtach.done."+a.id());
        boolean zh=p.locale().getLanguage().equals("zh");
        p.sendMessage(Component.text(zh?"✦ 成就解锁  ":"✦ Achievement unlocked  ",GOLD)
             .append(Component.text(a.name(zh),a.hidden()?LIGHT_PURPLE:AQUA)));
        p.playSound(p,Sound.UI_TOAST_CHALLENGE_COMPLETE,.35f,1.2f);
    }
    void refresh(Player p){
        var r=online.get(p.getUniqueId());
        if(r==null)return;
        int before=r.unlocked.size();
        var tags=p.getScoreboardTags();
        boolean sync=tags.contains("mtach.sync");
        for(Track t:TRACKS){
            if(!sync&&!tags.contains(t.flag))continue;
            int total=total(board,p,t.id);
            if(total>r.progress.getOrDefault(t.id,0)){
                r.progress.put(t.id,total);
                r.dirty=true;
            }
            for(var a:AchievementBook.ALL)
                if((a.id().equals(t.id)||a.id().startsWith(t.id+"_"))&&total>=a.goal())grant(p,r,a);
            p.removeScoreboardTag(t.flag);
        }
        if(sync)p.removeScoreboardTag("mtach.sync");
        // Grant signals may coexist (one falling gate can award several achievements).
        List<String> pending=null;
        for(String tag:tags)if(tag.startsWith(SIGNAL)){
            if(pending==null)pending=new ArrayList<>();
            pending.add(tag);
        }
        if(pending!=null)for(String tag:pending){
            var a=AchievementBook.find(tag.substring(SIGNAL.length()));
            if(a!=null)grant(p,r,a);
            p.removeScoreboardTag(tag);
        }
        if(r.unlocked.size()!=before)save(p.getUniqueId(),r);
    }
}
