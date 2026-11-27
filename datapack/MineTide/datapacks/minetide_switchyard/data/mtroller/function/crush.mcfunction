execute as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,dx=0,dy=0,dz=0]
kill @a[gamemode=!spectator,dx=0,dy=0,dz=0]
