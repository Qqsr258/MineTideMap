function mtach:gate/operator
function mtach:gate/clear_counts
execute as @e[type=#mttide:runners,tag=mt_tide,x=54,y=78,z=100,dx=0,dy=3,dz=3] at @s run function mttide:loot/crush
kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,tag=!mtg.guard,nbt=!{Invulnerable:1b},x=54,y=78,z=100,dx=0,dy=3,dz=3]
execute as @a[gamemode=!spectator,x=54,y=78,z=100,dx=0,dy=3,dz=3] run function mtach:gate/kill_player
execute if score #gate_owned mtg.sys matches 1 run function mtach:gate/finish
