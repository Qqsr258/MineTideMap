execute unless dimension minecraft:overworld run return 0

# Count this physical shutter separately from any other shutter on the same circuit.
function mtach:gate/operator
function mtach:gate/clear_counts
execute if block 43 78 55 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=43,y=78,z=55,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 43 78 55 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=43,y=78,z=55,dx=0,dy=0,dz=0]
execute if block 43 78 55 #mtgate:air as @a[gamemode=!spectator,x=43,y=78,z=55,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 43 79 55 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=43,y=79,z=55,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 43 79 55 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=43,y=79,z=55,dx=0,dy=0,dz=0]
execute if block 43 79 55 #mtgate:air as @a[gamemode=!spectator,x=43,y=79,z=55,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 43 80 55 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=43,y=80,z=55,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 43 80 55 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=43,y=80,z=55,dx=0,dy=0,dz=0]
execute if block 43 80 55 #mtgate:air as @a[gamemode=!spectator,x=43,y=80,z=55,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 44 78 55 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=44,y=78,z=55,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 44 78 55 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=44,y=78,z=55,dx=0,dy=0,dz=0]
execute if block 44 78 55 #mtgate:air as @a[gamemode=!spectator,x=44,y=78,z=55,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 44 79 55 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=44,y=79,z=55,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 44 79 55 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=44,y=79,z=55,dx=0,dy=0,dz=0]
execute if block 44 79 55 #mtgate:air as @a[gamemode=!spectator,x=44,y=79,z=55,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 44 80 55 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=44,y=80,z=55,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 44 80 55 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=44,y=80,z=55,dx=0,dy=0,dz=0]
execute if block 44 80 55 #mtgate:air as @a[gamemode=!spectator,x=44,y=80,z=55,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 45 78 55 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=45,y=78,z=55,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 45 78 55 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=45,y=78,z=55,dx=0,dy=0,dz=0]
execute if block 45 78 55 #mtgate:air as @a[gamemode=!spectator,x=45,y=78,z=55,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 45 79 55 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=45,y=79,z=55,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 45 79 55 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=45,y=79,z=55,dx=0,dy=0,dz=0]
execute if block 45 79 55 #mtgate:air as @a[gamemode=!spectator,x=45,y=79,z=55,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 45 80 55 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=45,y=80,z=55,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 45 80 55 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=45,y=80,z=55,dx=0,dy=0,dz=0]
execute if block 45 80 55 #mtgate:air as @a[gamemode=!spectator,x=45,y=80,z=55,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if score #gate_owned mtg.sys matches 1 run function mtach:gate/finish
