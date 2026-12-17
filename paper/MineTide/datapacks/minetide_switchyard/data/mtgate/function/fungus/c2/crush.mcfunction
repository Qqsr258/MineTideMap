function mtach:gate/operator
function mtach:gate/clear_counts
execute as @e[type=#mttide:runners,tag=mt_tide,x=118,y=77,z=113,dx=4,dy=4,dz=0] at @s run function mttide:loot/crush
kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,tag=!mtg.guard,nbt=!{Invulnerable:1b},x=118,y=77,z=113,dx=4,dy=4,dz=0]
execute as @a[gamemode=!spectator,x=118,y=77,z=113,dx=4,dy=4,dz=0] run function mtach:gate/kill_player
execute if score #gate_owned mtg.sys matches 1 run function mtach:gate/finish
