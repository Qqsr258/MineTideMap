function mtach:gate/operator
function mtach:gate/clear_counts
execute as @e[type=#mttide:runners,tag=mt_tide,x=97,y=75,z=100,dx=3,dy=3,dz=0] at @s run function mttide:loot/crush
kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,tag=!mtg.guard,nbt=!{Invulnerable:1b},x=97,y=75,z=100,dx=3,dy=3,dz=0]
execute as @a[gamemode=!spectator,x=97,y=75,z=100,dx=3,dy=3,dz=0] run function mtach:gate/kill_player
execute if score #gate_owned mtg.sys matches 1 run function mtach:gate/finish
