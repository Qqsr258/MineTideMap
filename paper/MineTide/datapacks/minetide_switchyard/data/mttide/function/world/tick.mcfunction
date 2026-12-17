execute if score #phase mtg.match = #phase mtg.match unless score #phase mtg.match matches 1 run return 0
execute if score #phase mtg.match matches 1 run function mttide:world/strength
execute if score #active mt.wave matches 1 run return run function mttide:world/active
execute if score #cool mt.wave matches 1.. run scoreboard players remove #cool mt.wave 1
scoreboard players add #housekeep mt.wave 1
execute if score #housekeep mt.wave matches 100.. run function mttide:world/sweep
execute if score #site mtg.sys matches 1 if entity @a[x=0,y=64,z=0,dx=159,dy=63,dz=159,gamemode=!spectator] run function mttide:world/countdown
