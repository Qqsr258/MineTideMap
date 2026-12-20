package net.minetide.shop;

import com.destroystokyo.paper.event.entity.EntityAddToWorldEvent;
import com.destroystokyo.paper.event.entity.EntityRemoveFromWorldEvent;
import java.util.*;
import net.kyori.adventure.text.Component;
import net.kyori.adventure.text.format.TextColor;
import net.kyori.adventure.text.format.TextDecoration;
import org.bukkit.*;
import org.bukkit.entity.*;
import org.bukkit.event.*;
import org.bukkit.event.player.*;
import org.bukkit.plugin.java.JavaPlugin;

/** One private, camera-facing column per nearby sign. The original displays remain build anchors. */
final class StationSigns implements Listener {
    private enum Dir { N,NE,E,SE,S,SW,W,NW,UP,DOWN }
    private record Row(String zh,String en,Dir dir){
        String arrow(int facing){
            if(dir==Dir.UP)return "↑";
            if(dir==Dir.DOWN)return "↓";
            return String.valueOf("↑↗→↘↓↙←↖".charAt((dir.ordinal()-facing)&7));
        }
    }
    private record Board(double x,double y,double z,int color,Row... rows){
        boolean matches(Entity e){
            return Math.abs(e.getX()-x)<.02&&Math.abs(e.getY()-y)<.02&&Math.abs(e.getZ()-z)<.02;
        }
        boolean near(Player p){
            double dx=p.getX()-x,dz=p.getZ()-z;
            return (p.getY()>=148)==(y>=150) && dx*dx+dz*dz<=32*32;
        }
        Component render(boolean zh,int facing){
            var lines=Component.text();
            for(int i=0;i<rows.length;i++){
                if(i!=0)lines.append(Component.newline());
                Row r=rows[i];
                lines.append(Component.text(zh?r.zh:r.en,TextColor.color(color),TextDecoration.BOLD))
                     .append(Component.text("  "+r.arrow(facing),TextColor.color(0xfff4c1),TextDecoration.BOLD));
            }
            return lines.build();
        }
    }
    private static Row row(String zh,String en,Dir dir){return new Row(zh,en,dir);}
    private static List<Board> layout(){
        var signs=new ArrayList<Board>();
        signs.add(new Board(50.5,144.1,25.5,0xffe093,
                row("地图调度","Maps",Dir.W),row("选队开局","Teams & Start",Dir.N),row("游戏设置","Settings",Dir.E)));
        signs.add(new Board(28.4,143.4,21.5,0xffe2a0,
                row("规则与教学","Rules & Tutorial",Dir.NW),row("选队大厅","Teams",Dir.NE)));
        signs.add(new Board(72.5,143.4,21.5,0xffe2a0,
                row("选队大厅","Teams",Dir.NW),row("游戏控制室","Settings",Dir.NE)));
        signs.add(new Board(50.5,143.4,45.8,0xffac89,
                row("靶场","Range",Dir.SE),row("自由对练","Duels",Dir.S),row("装备试用","Gear Trial",Dir.SW)));
        signs.add(new Board(50.5,154,47.5,0x99d8ff,
                row("探索与收藏","Collection",Dir.W),row("成就博物馆","Achievements",Dir.NW),
                row("观战回廊","Stands",Dir.S),row("个人档案","Profile",Dir.E),row("排行榜","Rankings",Dir.NE)));
        for(boolean east:new boolean[]{false,true}){
            for(int h:new int[]{0,10}){
                boolean low=h==0;
                signs.add(new Board(east?72.5:28.5,143.2+h,49.8,0x8feeda,
                        row("楼梯","Stairs",east?Dir.E:Dir.W),row("客梯","Lift",east?Dir.SE:Dir.SW),
                        low?row("竞技场","Arena",Dir.S):row("观战回廊","Stands",Dir.S)));
                Row stairs=low?row("二层楼梯","Stairs · 2F",Dir.UP):row("一层楼梯","Stairs · 1F",Dir.DOWN);
                for(double z:new double[]{51.44,61.56})
                    signs.add(new Board(east?87.5:13.5,143.03+h,z,0x9ef9eb,stairs));
                signs.add(new Board(east?86.93:14.07,144.25+h,low?54.5:58.5,0x9ef9eb,stairs));
                signs.add(new Board(east?76.5:24.5,142.19+h,58.93,0xa4ffdf,
                        low?row("上楼","Up",Dir.UP):row("下楼","Down",Dir.DOWN)));
            }
        }
        for(double x:new double[]{8.5,50.5,92.5})
            signs.add(new Board(x,143.6,64.7,0xfadaad,row("离场回收","Exit",Dir.N)));
        for(double x:new double[]{36.5,50.5,64.5})
            signs.add(new Board(x,146,9.05,x<50?0x54f6ff:x>51?0xffba78:0xffe093,row("下矿","Depart",Dir.DOWN)));
        return List.copyOf(signs);
    }
    private static final List<Board> SIGNS=layout();
    private final JavaPlugin plugin;
    private final World world;
    private final Map<Board,TextDisplay> anchors=new HashMap<>();
    private final Map<UUID,Map<Board,View>> views=new HashMap<>();
    private record View(TextDisplay display,int heading,boolean zh){}
    StationSigns(JavaPlugin plugin){
        this.plugin=plugin;
        world=Bukkit.getWorlds().getFirst();
        Bukkit.getPluginManager().registerEvents(this,plugin);
        world.getEntitiesByClass(TextDisplay.class).forEach(this::register);
        Bukkit.getScheduler().runTaskTimer(plugin,this::tick,2L,3L);
    }
    private void register(TextDisplay d){
        if(d.getWorld()!=world||d.getY()<142||d.getY()>155)return;
        var tags=d.getScoreboardTags();
        if(!tags.contains("hub")&&!tags.contains("station"))return;
        for(Board b:SIGNS)if(b.matches(d)){
            anchors.put(b,d);
            for(Player p:world.getPlayers())p.hideEntity(plugin,d);
            return;
        }
    }
    @EventHandler public void added(EntityAddToWorldEvent e){
        if(e.getEntity() instanceof TextDisplay d)register(d);
    }
    @EventHandler public void removed(EntityRemoveFromWorldEvent e){
        if(e.getEntity() instanceof TextDisplay d&&d.getWorld()==world)anchors.values().remove(d);
    }
    @EventHandler public void join(PlayerJoinEvent e){
        anchors.values().forEach(d->e.getPlayer().hideEntity(plugin,d));
    }
    @EventHandler public void quit(PlayerQuitEvent e){clear(e.getPlayer().getUniqueId());}
    @EventHandler public void changed(PlayerChangedWorldEvent e){clear(e.getPlayer().getUniqueId());}
    private void clear(UUID id){
        var v=views.remove(id);
        if(v!=null)v.values().forEach(s->s.display.remove());
    }
    void close(){new ArrayList<>(views.keySet()).forEach(this::clear);}

    private TextDisplay spawn(Player p,Board b,Component label){
        var pos=new Location(world,b.x,b.y,b.z);
        // Offset flush-mounted labels slightly so a rotated glyph stays in front of the backing.
        if(b.z==58.93)pos.subtract(0,0,.36);
        if(b.z==9.05)pos.add(0,0,.45);
        if(b.x==14.07||b.x==86.93)pos.add(b.x<50?.48:-.48,0,0);
        TextDisplay sign=world.spawn(pos,TextDisplay.class,d->{
            d.setVisibleByDefault(false);
            d.setPersistent(false);
            d.setInvulnerable(true);
            d.addScoreboardTag("mt.wayfinding");
            d.setBillboard(Display.Billboard.CENTER);
            d.setAlignment(TextDisplay.TextAlignment.LEFT);
            d.setLineWidth(320);
            d.setShadowed(true);
            d.setBackgroundColor(Color.fromARGB(158,10,19,23));
            d.setBrightness(new Display.Brightness(15,15));
            var tr=d.getTransformation();
            tr.getScale().set(b.rows.length>1?1.44f:1.12f);
            d.setTransformation(tr);
            d.text(label);
        });
        p.showEntity(plugin,sign);
        return sign;
    }
    private void tick(){
        for(Player p:world.getPlayers()){
            if(p.getY()<138||p.getY()>165||p.getX()<0||p.getX()>101||p.getZ()<0||p.getZ()>97){
                clear(p.getUniqueId());continue;
            }
            int heading=(Math.round(p.getYaw()/45f)+4)&7;
            boolean zh=p.locale().getLanguage().equals("zh");
            var own=views.computeIfAbsent(p.getUniqueId(),id->new HashMap<>());
            own.entrySet().removeIf(e->{
                if(anchors.containsKey(e.getKey())&&e.getKey().near(p)&&e.getValue().display.isValid())return false;
                e.getValue().display.remove();return true;
            });
            for(Board b:SIGNS){
                if(!b.near(p)||!anchors.containsKey(b))continue;
                View old=own.get(b);
                int angle=b.rows[0].dir.ordinal()<8?heading:0;
                if(old!=null&&old.heading==angle&&old.zh==zh)continue;
                Component label=b.render(zh,angle);
                TextDisplay sign=old==null?spawn(p,b,label):old.display;
                if(old!=null)sign.text(label);
                own.put(b,new View(sign,angle,zh));
            }
        }
    }
}

