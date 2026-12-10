execute unless dimension minecraft:overworld run return 0

# Count this physical shutter separately from any other shutter on the same circuit.
function mtach:gate/operator
function mtach:gate/clear_counts
execute if block 48 78 59 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=48,y=78,z=59,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 48 78 59 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=48,y=78,z=59,dx=0,dy=0,dz=0]
execute if block 48 78 59 #mtgate:air as @a[gamemode=!spectator,x=48,y=78,z=59,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 48 78 60 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=48,y=78,z=60,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 48 78 60 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=48,y=78,z=60,dx=0,dy=0,dz=0]
execute if block 48 78 60 #mtgate:air as @a[gamemode=!spectator,x=48,y=78,z=60,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 48 78 61 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=48,y=78,z=61,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 48 78 61 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=48,y=78,z=61,dx=0,dy=0,dz=0]
execute if block 48 78 61 #mtgate:air as @a[gamemode=!spectator,x=48,y=78,z=61,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 48 79 59 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=48,y=79,z=59,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 48 79 59 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=48,y=79,z=59,dx=0,dy=0,dz=0]
execute if block 48 79 59 #mtgate:air as @a[gamemode=!spectator,x=48,y=79,z=59,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 48 79 60 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=48,y=79,z=60,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 48 79 60 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=48,y=79,z=60,dx=0,dy=0,dz=0]
execute if block 48 79 60 #mtgate:air as @a[gamemode=!spectator,x=48,y=79,z=60,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 48 79 61 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=48,y=79,z=61,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 48 79 61 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=48,y=79,z=61,dx=0,dy=0,dz=0]
execute if block 48 79 61 #mtgate:air as @a[gamemode=!spectator,x=48,y=79,z=61,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 48 80 59 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=48,y=80,z=59,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 48 80 59 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=48,y=80,z=59,dx=0,dy=0,dz=0]
execute if block 48 80 59 #mtgate:air as @a[gamemode=!spectator,x=48,y=80,z=59,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 48 80 60 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=48,y=80,z=60,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 48 80 60 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=48,y=80,z=60,dx=0,dy=0,dz=0]
execute if block 48 80 60 #mtgate:air as @a[gamemode=!spectator,x=48,y=80,z=60,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 48 80 61 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=48,y=80,z=61,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 48 80 61 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=48,y=80,z=61,dx=0,dy=0,dz=0]
execute if block 48 80 61 #mtgate:air as @a[gamemode=!spectator,x=48,y=80,z=61,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if score #gate_owned mtg.sys matches 1 run function mtach:gate/finish
