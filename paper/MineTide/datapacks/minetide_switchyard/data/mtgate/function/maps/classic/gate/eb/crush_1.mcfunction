execute unless dimension minecraft:overworld run return 0

# Count this physical shutter separately from any other shutter on the same circuit.
function mtach:gate/operator
function mtach:gate/clear_counts
execute if block 67 78 80 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=67,y=78,z=80,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 67 78 80 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=67,y=78,z=80,dx=0,dy=0,dz=0]
execute if block 67 78 80 #mtgate:air as @a[gamemode=!spectator,x=67,y=78,z=80,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 67 79 80 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=67,y=79,z=80,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 67 79 80 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=67,y=79,z=80,dx=0,dy=0,dz=0]
execute if block 67 79 80 #mtgate:air as @a[gamemode=!spectator,x=67,y=79,z=80,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 67 80 80 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=67,y=80,z=80,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 67 80 80 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=67,y=80,z=80,dx=0,dy=0,dz=0]
execute if block 67 80 80 #mtgate:air as @a[gamemode=!spectator,x=67,y=80,z=80,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 68 78 80 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=68,y=78,z=80,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 68 78 80 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=68,y=78,z=80,dx=0,dy=0,dz=0]
execute if block 68 78 80 #mtgate:air as @a[gamemode=!spectator,x=68,y=78,z=80,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 68 79 80 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=68,y=79,z=80,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 68 79 80 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=68,y=79,z=80,dx=0,dy=0,dz=0]
execute if block 68 79 80 #mtgate:air as @a[gamemode=!spectator,x=68,y=79,z=80,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 68 80 80 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=68,y=80,z=80,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 68 80 80 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=68,y=80,z=80,dx=0,dy=0,dz=0]
execute if block 68 80 80 #mtgate:air as @a[gamemode=!spectator,x=68,y=80,z=80,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 69 78 80 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=69,y=78,z=80,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 69 78 80 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=69,y=78,z=80,dx=0,dy=0,dz=0]
execute if block 69 78 80 #mtgate:air as @a[gamemode=!spectator,x=69,y=78,z=80,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 69 79 80 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=69,y=79,z=80,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 69 79 80 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=69,y=79,z=80,dx=0,dy=0,dz=0]
execute if block 69 79 80 #mtgate:air as @a[gamemode=!spectator,x=69,y=79,z=80,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 69 80 80 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=69,y=80,z=80,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 69 80 80 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=69,y=80,z=80,dx=0,dy=0,dz=0]
execute if block 69 80 80 #mtgate:air as @a[gamemode=!spectator,x=69,y=80,z=80,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if score #gate_owned mtg.sys matches 1 run function mtach:gate/finish
