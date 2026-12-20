package net.minetide.shop;

import java.util.*;
import java.util.stream.Collectors;
import org.bukkit.*;
import org.bukkit.entity.*;
import org.bukkit.event.*;
import org.bukkit.event.inventory.*;
import org.bukkit.event.player.*;
import org.bukkit.inventory.*;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.scoreboard.Scoreboard;
import org.bukkit.persistence.PersistentDataType;
import net.kyori.adventure.text.Component;
import static net.kyori.adventure.text.format.NamedTextColor.*;

/** Physical station kiosks share the same commands as the existing lobby triggers. */
final class StationHub implements Listener {
    private final JavaPlugin plugin;
    private final Scoreboard board;
    private final World world;
    private final LobbyArena arena;
    private final StationGallery gallery;
    private final NamespacedKey title;
    private final Map<UUID,Integer> last = new HashMap<>();
    static final String[] MAPS={"—","经典矿井","冰冻矿井","随机","巨蕈深窟","熔核深井","超导磁浮所","量子对撞环"};
    private static final String[] SETTINGS={"goal","limit","growth","wavegap","asym"};
    private static final String[] LABELS={"绿宝石目标","时限 / 分","成长 / 分","怪潮 / 秒","非对称模式"};
    private static final String[] EN={"Emeralds","Time / min","Scaling / min","Waves / sec","Boosted team"};
    private static final int[][] PRESETS={{5,15,25,40,60,100},{0,10,15,20,30,60},{1,2,3,5,10},{15,30,60,90,120,300},{0,1,2}};
    private static final Material[] ICONS={Material.EMERALD,Material.CLOCK,Material.ZOMBIE_HEAD,Material.BELL,Material.BEACON};

    StationHub(JavaPlugin plugin,Scoreboard board,LobbyArena arena,StationGallery gallery){
        this.gallery=gallery;
        this.plugin=plugin;this.board=board;this.arena=arena;
        world=Bukkit.getWorlds().getFirst();
        title=new NamespacedKey(plugin,"hall_title");
        Bukkit.getPluginManager().registerEvents(this,plugin);
        Bukkit.getScheduler().runTaskTimer(plugin,this::refresh,20L,20L);
    }
    private int score(String obj,String key){
        var o=board.getObjective(obj);
        return o==null?0:o.getScore(key).getScore();
    }
    int setting(String id){return score("mtg.match","#"+id);}
    boolean here(Player p){
        var l=p.getLocation();
        return p.isOnline()&&!p.isDead()&&p.getGameMode()==GameMode.ADVENTURE&&l.getWorld()==world
            &&l.getY()>=139&&l.getY()<166&&l.getX()>=0&&l.getX()<101&&l.getZ()>=0&&l.getZ()<97
            &&p.getScoreboardTags().contains("mtg.member")&&!p.getScoreboardTags().contains("mtg.kitted");
    }
    void run(Player p,String fn){
        Bukkit.dispatchCommand(Bukkit.getConsoleSender(),"minecraft:execute as "+p.getUniqueId()+" at @s run function "+fn);
    }
    private void display(Map<String,Component> rows){
        for(TextDisplay d:world.getEntitiesByClass(TextDisplay.class)){
            for(String tag:d.getScoreboardTags()){
                var c=rows.get(tag);
                if(c!=null&&!c.equals(d.text()))d.text(c);
            }
        }
    }
    private String roster(String team){
        var t=board.getTeam(team);
        return world.getPlayers().stream().filter(p->t!=null&&t.hasEntry(p.getName())&&p.getScoreboardTags().contains("mtg.play"))
            .map(Player::getName).sorted().collect(Collectors.joining("  "));
    }
    Component withTitle(Player p,Component message){
        var id=p.getPersistentDataContainer().get(title,PersistentDataType.STRING);
        if(id==null)return message;
        var a=AchievementBook.find(id);
        if(a==null||!gallery.done(p,id))return message;
        return Component.text(a.name(cn(p)),GOLD).append(Component.text("   ")).append(message);
    }
    private void refresh(){
        if(world.getPlayers().isEmpty())return;
        var north=roster("mt_north");var east=roster("mt_east");
        int i=score("mt.maps","#choice");
        String state=switch(setting("phase")){case 1->"对局中";case 2->"结算中";case 3->"准备中";default->"等待开局";};
        var rows=new HashMap<String,Component>();
        rows.put("hub.status",Component.text(state+"  /  "+MAPS[i>=0&&i<MAPS.length?i:0]+"   ◆ "+setting("goal")+"    "+(setting("limit")==0?"∞":setting("limit")+" min"),GOLD));
        rows.put("hub.roster36",Component.text(north.isEmpty()?"—":north,AQUA));
        rows.put("hub.roster64",Component.text(east.isEmpty()?"—":east,GOLD));
        for(int k=0;k<SETTINGS.length;k++){
            int v=setting(SETTINGS[k]);
            String label=switch(k){
                case 1 -> v==0?"∞":v+" min";
                case 2 -> v+" min";
                case 3 -> v+" s";
                case 4 -> new String[]{"标准","青队","橙队"}[Math.clamp(v,0,2)];
                default -> Integer.toString(v);
            };
            rows.put("hub.set."+SETTINGS[k],Component.text(label,GOLD));
        }
        display(rows);
        for(Player p:world.getPlayers())if(p.getOpenInventory().getTopInventory().getHolder() instanceof Panel panel){
            if(!here(p)||setting("phase")==3)p.closeInventory();
            else if(panel.kind.equals("settings"))drawSettings(p,panel);
        }
    }
    private static boolean cn(Player p){return p.locale().getLanguage().equals("zh");}
    private static String lang(Player p,String zh,String en){return cn(p)?zh:en;}
    private static final class Panel implements InventoryHolder {
        final Inventory inv;
        final String kind;
        final Map<Integer,String> buttons=new HashMap<>();
        Panel(String kind,String name){
            this.kind=kind;
            inv=Bukkit.createInventory(this,54,Component.text(name));
        }
        public Inventory getInventory(){return inv;}
        void put(int slot,Material material,String name,String action){
            var stack=new ItemStack(material);
            stack.editMeta(m->m.displayName(Component.text(name,AQUA)));
            inv.setItem(slot,stack);
            if(action!=null)buttons.put(slot,action);
        }
    }
    private String value(Player p,int row,int v){
        if(row==1&&v==0)return "∞";
        if(row==4)return (cn(p)?new String[]{"标准","青队","橙队"}:new String[]{"Off","Cyan","Orange"})[Math.clamp(v,0,2)];
        return String.valueOf(v);
    }
    private void drawSettings(Player p,Panel m){
        for(int i=0;i<5;i++){
            String key=SETTINGS[i];int v=setting(key);
            String label=(cn(p)?LABELS:EN)[i]+"  "+value(p,i,v);
            m.put(i*9,ICONS[i],label,null);
            if(i!=4){
                m.put(i*9+1,Material.RED_DYE,label+"   −1","set:"+key+"_remove");
                m.put(i*9+8,Material.LIME_DYE,label+"   +1","set:"+key+"_add");
            }
            for(int k=0;k<PRESETS[i].length;k++){
                int n=PRESETS[i][k];
                m.put(9*i+k+2,n==v?Material.LIME_CONCRETE:Material.PAPER,(cn(p)?LABELS:EN)[i]+"  "+value(p,i,n),"set:"+key+"_set_"+n);
            }
        }
        m.put(45,Material.ARROW,"←","home");
        m.put(47,Material.ENDER_EYE,lang(p,"随机分队","Shuffle teams"),"shuffle");
        m.put(49,Material.EMERALD_BLOCK,lang(p,"开始对局","Play"),"start");
        m.put(51,Material.DIAMOND,lang(p,"单人测试","Solo test"),"practice");
        m.put(53,Material.REDSTONE_BLOCK,lang(p,"重置本局","Reset round"),"reset");
    }
    private void profile(Player p,Panel m){
        run(p,"hub:profile");
        int wins=score("mt.hwins",p.getName()),games=score("mt.hgames",p.getName());
        m.put(10,Material.GOLDEN_HELMET,lang(p,"胜场 / 总局数 ","Wins / games ")+wins+" / "+games,null);
        m.put(12,Material.DIAMOND_SWORD,lang(p,"玩家击杀 ","PvP kills ")+score("mt.hkills",p.getName()),null);
        m.put(14,Material.TARGET,lang(p,"胜率 ","Win rate ")+(games==0?"—":Math.round(100.0*wins/games)+"%"),null);
        m.put(16,Material.WRITABLE_BOOK,lang(p,"成就与称号","Achievements & titles"),"awards");
        int i=0;
        for(String obj:new String[]{"mtach.dmg","mtach.smith","mtach.swept","mtach.haul_total"}){
            String[] labels=cn(p)?new String[]{"累计伤害","锻造次数","清道夫","运输总量"}:new String[]{"Damage","Orders","Sweeper","Cargo"};
            m.put(28+2*i,new Material[]{Material.IRON_SWORD,Material.ANVIL,Material.ROTTEN_FLESH,Material.MINECART}[i],labels[i]+"  "+score(obj,p.getName())/(i==0?1000:1),null);i++;
        }
        m.put(49,Material.BARRIER,lang(p,"卸下称号","Remove title"),"clear");
    }
    private void awards(Player p,Panel panel){
        run(p,"hub:profile");
        boolean zh=cn(p);
        int count=0;
        int[] slots={10,12,14,16,28,30,32,34};
        for(var g:AchievementBook.Group.values()){
            var group=AchievementBook.entries(g);
            int done=(int)group.stream().filter(a->gallery.done(p,a.id())).count();
            count+=done;
            int slot=slots[g.ordinal()];
            var icon=new ItemStack(g.icon);
            icon.editMeta(meta->{
                meta.displayName(Component.text(g.name(zh),done==group.size()?GOLD:AQUA));
                meta.setEnchantmentGlintOverride(done==group.size());
                meta.lore(List.of(Component.text(AchievementBook.progress(done,group.size())+"  "+done+" / "+group.size(),GREEN),
                        Component.text(zh?"点击查看":"Click to browse",GRAY)));
            });
            panel.inv.setItem(slot,icon);
            panel.buttons.put(slot,"group:"+g.name());
        }
        panel.put(49,Material.NETHER_STAR,lang(p,"个人档案  ","Profile  ")+count+" / "+AchievementBook.ALL.size(),"profile");
    }

    private void category(Player p,Panel panel,AchievementBook.Group group){
        boolean zh=cn(p);
        var cells=AchievementBook.page(group);
        int earned=(int)cells.stream().filter(c->gallery.done(p,c.entry().id())).count();
        panel.put(4,group.icon,group.name(zh)+"  "+earned+" / "+cells.size(),null);
        var groups=AchievementBook.Group.values();
        var prev=groups[Math.floorMod(group.ordinal()-1,groups.length)];
        var next=groups[(group.ordinal()+1)%groups.length];
        panel.put(47,prev.icon,"← "+prev.name(zh),"group:"+prev.name());
        panel.put(51,next.icon,next.name(zh)+" →","group:"+next.name());
        for(var cell:cells){
            var a=cell.entry();
            int slot=cell.slot();
            boolean done=gallery.done(p,a.id());
            if(a.hidden()&&!done){
                panel.put(slot,Material.GRAY_DYE,"???",null);
                continue;
            }
            var icon=new ItemStack(a.icon());
            icon.editMeta(meta->{
                meta.displayName(Component.text((done?"✓ ":"○ ")+a.name(zh),done?GREEN:GRAY));
                meta.setEnchantmentGlintOverride(done);
                meta.addItemFlags(org.bukkit.inventory.ItemFlag.HIDE_ATTRIBUTES);
                var lore=new ArrayList<Component>();
                String rest=a.description(zh);
                if(group==AchievementBook.Group.EXPLORE){
                    String map=switch(a.id()){
                        case "lost" -> zh?"全地图":"All maps";
                        case "hidden_passage","quiet","ringing","dance" -> zh?"经典矿井":"Classic Mine";
                        case "button_hunter","tiger","chase","stealth" -> zh?"冰冻矿井":"Frozen Mine";
                        default -> zh?"巨蕈深窟":"Giant Fungal Cavern";
                    };
                    lore.add(Component.text(map,GOLD));
                    if(rest.contains(" · "))rest=rest.substring(rest.indexOf(" · ")+3);
                }
                int width=zh?21:41;
                while(rest.length()>width){
                    int end=zh?width:rest.lastIndexOf(' ',width);
                    if(end<1)end=width;
                    lore.add(Component.text(rest.substring(0,end),GRAY));rest=rest.substring(end).stripLeading();
                }
                lore.add(Component.text(rest,GRAY));
                if(done){
                    boolean worn=a.id().equals(p.getPersistentDataContainer().get(title,PersistentDataType.STRING));
                    lore.add(Component.text(worn?(zh?"已佩戴":"Equipped"):lang(p,"点击佩戴称号","Click to equip title"),GOLD));
                }else{
                    var c=gallery.counter(p,a.id());
                    if(c!=null)lore.add(Component.text(AchievementBook.progress(c.value(),c.goal())+"  "+
                            c.label(zh)+(a.id().equals("lost")?"s":""),AQUA));
                    else lore.add(Component.text(zh?"未解锁":"Locked",DARK_GRAY));
                }
                meta.lore(lore);
            });
            panel.inv.setItem(slot,icon);
            if(done)panel.buttons.put(slot,"title:"+a.id());
        }
        panel.put(45,Material.ARROW,lang(p,"返回成就簿","Back to achievements"),"awards");
        panel.put(49,Material.PLAYER_HEAD,lang(p,"个人档案","Profile"),"profile");
        p.openInventory(panel.inv);
    }
    static String diaryTitle(Player p){
        return lang(p,"探索日记","Explorer's Journal");
    }
    void open(Player p,String key){
        Panel m=new Panel(key,switch(key){
            case "trial" -> lang(p,"训练库 · 点击领取","Training gear");
            case "awards" -> lang(p,"成就簿","Achievements");
            case "navigate" -> lang(p,"快捷传送","Fast Travel");
            case "profile" -> lang(p,"矿工档案","Miner profile");
            case "settings" -> lang(p,"对局设置","Game settings");
            case "confirm" -> lang(p,"确认重置？","Reset match?");
            default -> diaryTitle(p);
        });
        switch(key){
            case "trial" -> arena.catalog(m.inv);
            case "awards" -> awards(p,m);
            case "profile" -> profile(p,m);
            case "settings" -> drawSettings(p,m);
            case "confirm" -> m.put(22,Material.REDSTONE_BLOCK,lang(p,"确认重置本局","Confirm reset"),"reset_confirm");
            case "home" -> {
                m.put(10,Material.ORANGE_WOOL,lang(p,"橙队","Orange"),"east");
                m.put(12,Material.COMPASS,lang(p,"自动分队","Auto"),"auto");
                m.put(14,Material.ENDER_EYE,lang(p,"随机分队","Shuffle"),"shuffle");
                m.put(16,Material.CYAN_WOOL,lang(p,"青队","Cyan"),"north");

                m.put(21,Material.SPYGLASS,lang(p,"观战","Spectate"),"watch");
                m.put(23,Material.OAK_DOOR,lang(p,"退出队伍","Leave team"),"wait");

                m.put(29,Material.EMERALD,lang(p,"开始对局","Start"),"start");
                m.put(31,Material.REPEATER,lang(p,"游戏设置","Settings"),"settings");
                m.put(33,Material.MAP,lang(p,"选择地图","Select Map"),"go:1");

                m.put(46,Material.BOOK,lang(p,"成就称号","Achievements"),"awards");
                m.put(48,Material.PLAYER_HEAD,lang(p,"个人档案","Profile"),"profile");
                m.put(50,Material.LANTERN,lang(p,"新手教学","Tutorial"),"tutorial");
                m.put(52,Material.REDSTONE_BLOCK,lang(p,"重置对局","Reset"),"reset");
            }
        }
        if(key.equals("navigate")){
            String[] a=cn(p)?new String[]{"中央广场","地图调度","选队","控制室","玩法教学","服务站","竞技场入口","成就馆","排行榜","收藏馆","档案","看台"}:new String[]{"Plaza","Maps","Teams","Settings","Tutorial","Service","Training","Museum","Ranks","Collection","Profile","Stands"};
            Material[] icons={Material.BEACON,Material.FILLED_MAP,Material.CYAN_BANNER,Material.REPEATER,
                Material.LECTERN,Material.BELL,Material.DIAMOND_SWORD,Material.NETHER_STAR,
                Material.GOLDEN_HELMET,Material.AMETHYST_CLUSTER,Material.PLAYER_HEAD,Material.SPYGLASS};
            for(int i=0;i<a.length;i++)m.put(10+9*(i/4)+2*(i%4),icons[i],a[i],"go:"+i);
        }
        if(!key.equals("home")&&!key.equals("trial"))m.put(45,Material.ARROW,"←","home");
        p.openInventory(m.inv);
    }

    private static final int[][] DEST={{50,140,35},{13,140,39},{50,140,19},{87,140,13},{13,140,9},{87,140,36},{50,140,61},{13,150,15},{87,150,15},{13,150,35},{87,150,35},{50,150,65}};
    private void go(Player p,int x,int y,int z){
        var dst=new Location(world,x+.5,y,z+.5,z>=61?0:180,0);
        if(!dst.getBlock().isPassable()||!dst.clone().add(0,1,0).getBlock().isPassable()||
            dst.clone().subtract(0,1,0).getBlock().isPassable())return;
        p.teleport(dst);p.playSound(p,Sound.BLOCK_PISTON_EXTEND,.6f,.75f);
    }
    private void act(Player p,String a){
        if(!here(p)||setting("phase")==3)return;
        if(p.getScoreboardTags().contains("mtg.duel")){
            if(a.equals("trial"))open(p,a);
            return;
        }
        if(a.startsWith("set:")){
            if(setting("phase")==0)run(p,"mtgame:lobby/wall/"+a.substring(4));
            open(p,"settings");return;
        }
        if(a.startsWith("go:")){
            int[] dst=DEST[Integer.parseInt(a.substring(3))];go(p,dst[0],dst[1],dst[2]);return;
        }
        if(a.startsWith("group:")){
            var group=AchievementBook.Group.valueOf(a.substring(6));
            category(p,new Panel(a,group.name(cn(p))),group);
            return;
        }
        if(a.startsWith("title:")){
            var entry=AchievementBook.find(a.substring(6));
            if(entry!=null&&gallery.done(p,entry.id())){
                p.getPersistentDataContainer().set(title,PersistentDataType.STRING,entry.id());
                p.sendActionBar(Component.text(entry.name(cn(p)),GOLD));
            }
            return;
        }
        switch(a){
            case "home","profile","awards","navigate","settings" -> open(p,a);
            case "goal","limit","growth","wavegap","asym" -> open(p,"settings");
            case "reset" -> {
                run(p,"mtgame:lobby/reset_prompt");
                if(setting("phase")==1||setting("phase")==2)open(p,"confirm");
            }
            case "clear" -> {p.getPersistentDataContainer().remove(title);open(p,"profile");}
            case "tutorial" -> {if(setting("phase")==0)run(p,"mttut:player/start");}
            case "north","east" -> run(p,"mtgame:lobby/team/"+a);
            case "auto","start","practice","shuffle","watch","wait","reset_confirm" -> run(p,"mtgame:lobby/"+a);
        }
    }
    @EventHandler public void click(PlayerInteractEntityEvent e){
        if(!(e.getRightClicked() instanceof Interaction entity)||e.getHand()!=EquipmentSlot.HAND)return;
        for(String tag:entity.getScoreboardTags())if(tag.startsWith("hall.")){
            e.setCancelled(true);Player p=e.getPlayer();
            int tick=Bukkit.getCurrentTick();
            Integer previous=last.put(p.getUniqueId(),tick);
            if(previous!=null&&tick-previous<4)return;
            act(p,tag.substring(5));return;
        }
    }
    @EventHandler public void clickAt(PlayerInteractAtEntityEvent e){click(e);}
    @EventHandler public void quit(PlayerQuitEvent e){last.remove(e.getPlayer().getUniqueId());}
    @EventHandler public void clickMenu(InventoryClickEvent e){
        if(!(e.getView().getTopInventory().getHolder() instanceof Panel m))return;
        e.setCancelled(true);
        int i=e.getRawSlot();
        if(!(e.getWhoClicked() instanceof Player p)||i<0||i>=54||!e.isLeftClick()||e.isShiftClick())return;
        String action=m.buttons.get(i);
        Bukkit.getScheduler().runTask(plugin,()->{
            if(!here(p)||p.getOpenInventory().getTopInventory().getHolder()!=m)return;
            if(m.kind.equals("trial")){arena.take(p,i);return;}
            if(action==null)return;
            p.closeInventory();act(p,action);
        });
    }
    @EventHandler public void drag(InventoryDragEvent e){
        if(e.getView().getTopInventory().getHolder() instanceof Panel)e.setCancelled(true);
    }
}
