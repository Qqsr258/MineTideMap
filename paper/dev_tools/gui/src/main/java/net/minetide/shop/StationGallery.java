package net.minetide.shop;

import java.util.*;
import net.kyori.adventure.text.Component;
import static net.kyori.adventure.text.format.NamedTextColor.*;
import org.bukkit.*;
import org.bukkit.entity.*;
import org.bukkit.event.*;
import org.bukkit.event.player.*;
import org.bukkit.event.world.EntitiesLoadEvent;
import org.bukkit.inventory.ItemStack;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.scoreboard.Scoreboard;

/** The physical kiosks are shared. Only the owner can track their two non-saving displays per plinth. */
final class StationGallery implements Listener {
    private record Stand(int x, int z, String zh, String en, List<String> ids) {
        Stand(int x,int z,String zh,String en,String... ids){this(x,z,zh,en,List.of(ids));}
        boolean near(Player p){
            return Math.abs(p.getX()-x-.5)<26 && Math.abs(p.getZ()-z-.5)<23;
        }
    }
    private static Stand group(int x,int z,AchievementBook.Group g){
        return new Stand(x,z,g.zh,g.en,AchievementBook.entries(g).stream().map(AchievementBook.Entry::id).toList());
    }
    private static final List<Stand> STANDS=List.of(
        group(5,5,AchievementBook.Group.CAREER),
        group(13,5,AchievementBook.Group.COMBAT),
        group(21,5,AchievementBook.Group.MINING),
        group(5,12,AchievementBook.Group.FORGE),
        group(13,12,AchievementBook.Group.ENGINEERING),
        group(21,12,AchievementBook.Group.WAVE),
        group(6,28,AchievementBook.Group.EXPLORE),
        new Stand(6,35,"矿洞闹鬼","Haunting the Mine","haunting_the_mine"),
        new Stand(6,42,"按钮猎人","Button Hunter","button_hunter"),
        new Stand(19,28,"小心头顶","Watchout Above","watchout_above"),
        group(19,35,AchievementBook.Group.SECRET),
        new Stand(19,42,"发现暗道","Hidden Passage","hidden_passage")
    );
    private final JavaPlugin plugin;
    private final World world;
    private final Scoreboard board;
    private final Map<UUID,Map<Stand,View>> views=new HashMap<>();
    private final AchievementTiers journal;

    StationGallery(JavaPlugin plugin,Scoreboard board,AchievementTiers journal){
        this.journal=journal;
        this.plugin=plugin;
        this.board=board;
        world=Bukkit.getWorlds().getFirst();
        Bukkit.getPluginManager().registerEvents(this,plugin);
        world.getPlayers().forEach(this::hideOriginals);
        Bukkit.getScheduler().runTaskTimer(plugin,this::refresh,10,10);
    }

    // Keep the original build intact, including the right-click targets and their labels.
    private boolean original(Entity e){
        if(!(e instanceof Display)||!e.getScoreboardTags().contains("station"))return false;
        for(Stand s:STANDS){
            if(Math.abs(e.getX()-s.x-.5)>.01)continue;
            double dz=Math.abs(e.getZ()-s.z-.5);
            if(e instanceof ItemDisplay && Math.abs(e.getY()-153)<.01 && dz<.01)return true;
            if(e instanceof TextDisplay && Math.abs(e.getY()-150.27)<.01 && Math.abs(dz-.54)<.01)return true;
        }
        return false;
    }
    private void hideOriginals(Player p){
        for(Display d:world.getEntitiesByClass(Display.class))if(original(d))p.hideEntity(plugin,d);
    }
    @EventHandler public void join(PlayerJoinEvent e){hideOriginals(e.getPlayer());}
    @EventHandler public void loaded(EntitiesLoadEvent e){
        if(e.getWorld()!=world||e.getChunk().getX()<0||e.getChunk().getX()>1||
            e.getChunk().getZ()<0||e.getChunk().getZ()>2)return;
        for(Entity d:e.getEntities())if(original(d))for(Player p:world.getPlayers())p.hideEntity(plugin,d);
    }
    @EventHandler public void quit(PlayerQuitEvent e){remove(e.getPlayer().getUniqueId());}
    @EventHandler public void worldChange(PlayerChangedWorldEvent e){remove(e.getPlayer().getUniqueId());}
    private void remove(UUID id){
        var row=views.remove(id);
        if(row!=null)row.values().forEach(View::clear);
    }
    void close(){new ArrayList<>(views.keySet()).forEach(this::remove);}

    boolean done(Player p,String id){return journal.done(p,id);}
    private int score(Player p,String name){
        var o=board.getObjective(name);
        return o==null?0:Math.max(0,o.getScore(p.getName()).getScore());
    }
    record Counter(int value,int goal,boolean best){
        String label(boolean zh){
            return (best?(zh?"最佳 ":"Best "):"")+Math.min(value,goal)+" / "+goal;
        }
    }
    Counter counter(Player p,String id){
        var entry=AchievementBook.find(id);
        if(entry!=null&&entry.goal()>1&&AchievementTiers.total(board,p,id)<0)
            return new Counter(journal.value(p,entry.track()),entry.goal(),false);
        int wins=switch(id){
            case "first_win" -> 1;
            case "apprentice" -> 5;
            case "intermediate_miner" -> 10;
            case "master_miner" -> 50;
            default -> 0;
        };
        if(wins!=0)return new Counter(score(p,"mt.hwins"),wins,false);
        return switch(id){
            case "lost" -> new Counter(score(p,"mt.best_away")/20,400,true);
            case "haunting_the_mine" -> new Counter(score(p,"mt.best_death"),15,true);
            case "massacre" -> new Counter(score(p,"mt.best_kill"),15,true);
            case "crazy_miner" -> new Counter(score(p,"mt.best_ore"),20,true);
            default -> {
                int total=AchievementTiers.total(board,p,id);
                if(total<0)yield null;
                int goal=AchievementBook.find(id).goal();
                yield new Counter(total,Math.max(1,goal),false);
            }
        };
    }

    private record Face(Material icon,boolean glint,Component label){}
    private Face face(Player p,Stand s){
        boolean zh=p.locale().getLanguage().equals("zh");
        int n=0;
        String next=null,earned=null;
        for(String id:s.ids){
            if(done(p,id)){n++;earned=id;}
            else if(next==null)next=id;
        }
        boolean complete=next==null;
        String id=complete?earned:next;
        var d=AchievementBook.find(id);
        boolean hidden=!complete&&d.hidden();
        int size=s.ids.size();
        String name=hidden&&size==1?"???":zh?s.zh:s.en;
        Material icon=size>1?(n==0?d.group().icon:AchievementBook.find(earned).icon()):
                complete?d.icon():hidden?Material.GRAY_DYE:Material.LIGHT_GRAY_DYE;
        var color=complete?GREEN:hidden&&n==0?DARK_GRAY:AQUA;
        Component title=Component.text(name,complete?GOLD:WHITE);
        if(size>1)title=title.append(Component.text("  "+n+"/"+size,color));
        Counter c=complete||hidden?null:counter(p,id);
        Component detail;
        if(complete)detail=Component.text(zh?"✓ 已完成":"✓ Complete",GREEN);
        else if(hidden)detail=Component.text(n==0?(zh?"未解锁":"Locked"):"???",GRAY);
        else{
            detail=size==1?Component.empty():Component.text(d.name(zh)+"  ");
            if(c!=null)detail=detail.append(Component.text(c.label(zh)+(id.equals("lost")?"s":""),AQUA));
            else detail=detail.append(Component.text("0 / 1",GRAY));
        }
        int fill=size>1||c==null?10*n/size:Math.min(10,10*c.value/c.goal);
        Component bar=Component.text("▌".repeat(fill),color).append(Component.text("▌".repeat(10-fill),DARK_GRAY));
        return new Face(icon,n>0,title.appendNewline().append(detail).appendNewline().append(bar));
    }
    private static void configure(Display d,float size){
        d.setVisibleByDefault(false);
        d.setPersistent(false);
        d.setInvulnerable(true);
        d.addScoreboardTag("mt.hall_private");
        d.setBillboard(Display.Billboard.VERTICAL);
        d.setBrightness(new Display.Brightness(15,15));
        var transform=d.getTransformation();
        transform.getScale().set(size);
        d.setTransformation(transform);
    }
    private final class View {
        private final ItemDisplay icon;
        private final TextDisplay label;
        private Face rendered;
        View(Player p,Stand s,Face face){
            var center=new Location(world,s.x+.5,153.95,s.z+.5);
            icon=world.spawn(center,ItemDisplay.class,d->{
                configure(d,1.46f);
                d.setItemDisplayTransform(ItemDisplay.ItemDisplayTransform.FIXED);
            });
            label=world.spawn(center.clone().subtract(0,1.88,0),TextDisplay.class,d->{
                configure(d,1.07f);
                d.setLineWidth(240);
                d.setShadowed(true);
                d.setBackgroundColor(Color.fromARGB(165,8,17,24));
            });
            paint(face);
            p.showEntity(plugin,icon);
            p.showEntity(plugin,label);
        }
        void paint(Face face){
            if(face.equals(rendered))return;
            if(rendered==null||rendered.icon!=face.icon||rendered.glint!=face.glint){
                ItemStack item=new ItemStack(face.icon);
                item.editMeta(m->m.setEnchantmentGlintOverride(face.glint));
                icon.setItemStack(item);
            }
            label.text(face.label);
            rendered=face;
        }
        boolean valid(){return icon.isValid()&&label.isValid();}
        void clear(){icon.remove();label.remove();}
    }
    private void refresh(){
        for(Player p:world.getPlayers()){
            UUID id=p.getUniqueId();
            if(p.isDead()||p.getY()<147||p.getY()>165||p.getX()<0||p.getX()>39||p.getZ()<0||p.getZ()>56){
                remove(id);
                continue;
            }
            if(!views.containsKey(id)){
                Bukkit.dispatchCommand(Bukkit.getConsoleSender(),"minecraft:execute as "+id+" run function hub:profile");
                views.put(id,new HashMap<>());
            }
            var row=views.get(id);
            for(Stand s:STANDS){
                View view=row.get(s);
                boolean near=s.near(p)&&world.isChunkLoaded(s.x>>4,s.z>>4);
                if(view!=null&&(!near||!view.valid())){
                    view.clear();
                    row.remove(s);
                    view=null;
                }
                if(!near)continue;
                Face face=face(p,s);
                if(view==null)row.put(s,new View(p,s,face));
                else view.paint(face);
            }
        }
    }
}

