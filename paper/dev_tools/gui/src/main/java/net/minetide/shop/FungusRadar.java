package net.minetide.shop;

import java.util.*;
import net.kyori.adventure.text.Component;
import net.kyori.adventure.text.format.TextColor;
import net.kyori.adventure.key.Key;
import org.bukkit.World;
import org.bukkit.entity.TextDisplay;

/** Both mushroom boards share the same north-up projection of the pathfinding grid. */
final class FungusRadar {
    private static final int N=24;
    private static final int DARK=0x17242e, ROAD=0xe5edf2, SIDE=0x7091ac, WAVE=0xffdc51;
    private final int[] base=new int[N*N];
    private final World world;
    private static int pixel(int u){return Math.clamp(u*N/160,0,N-1);}
    private static int cell(int x,int z){return pixel(z)*N+pixel(x);}
    FungusRadar(World world,byte[] floor){
        this.world=world;
        int[] count=new int[N*N];
        for(int i=0;i<floor.length;i++)if(floor[i]!=0)count[cell(i%160,i/160)]++;
        for(int i=0;i<base.length;i++)base[i]=count[i]<3?DARK:count[i]>=22?ROAD:SIDE;
        for(int point:new int[]{FungusRoutes.START[0],FungusRoutes.START[1],FungusRoutes.START[2],FungusRoutes.END[2],FungusRoutes.END[3]})
            base[cell(point%160,point/160)]=0xff7a85;
        for(int z:new int[]{20,80})base[cell(80,z)]=0x84f49d;
        for(int x:new int[]{55,105}){
            int i=cell(x,140);
            base[i]=base[i-N]=base[i-N*2]=x==55?0x64e9f1:0xffbb63;
        }
    }
    void draw(Collection<FungusGame.Walker> mobs){
        List<TextDisplay> maps=new ArrayList<>(2);
        for(int x:new int[]{61,99}){
            if(!world.isChunkLoaded(x>>4,139>>4))continue;
            for(var e:world.getChunkAt(x>>4,139>>4).getEntities()){
                if(e instanceof TextDisplay d&&d.getScoreboardTags().contains("mtf.screen3")&&
                        (d.getScoreboardTags().contains("mtn.screen_map_north")||d.getScoreboardTags().contains("mtn.screen_map_east")))maps.add(d);
            }
        }
        if(maps.isEmpty())return;
        char[] marks=new char[base.length];
        for(var w:mobs){
            var mob=w.mob;
            if(!mob.isValid()||mob.isDead())continue;
            int i=cell((int)mob.getX(),(int)mob.getZ());
            marks[i]="↓↙←↖↑↗→↘".charAt(Math.round(mob.getYaw()/45f)&7);
        }
        var out=Component.text().font(Key.key("minecraft:uniform"));
        for(int z=0;z<N;z++){
            if(z!=0)out.append(Component.newline());
            int end=(z+1)*N;
            for(int i=z*N;i<end;){
                if(marks[i]!=0){
                    out.append(Component.text(String.valueOf(marks[i++]),TextColor.color(WAVE)));
                    continue;
                }
                int start=i++;
                while(i<end&&marks[i]==0&&base[i]==base[start])i++;
                out.append(Component.text("█".repeat(i-start),TextColor.color(base[start])));
            }
        }
        var image=out.build();
        for(var map:maps)if(!image.equals(map.text()))map.text(image);
    }
}

