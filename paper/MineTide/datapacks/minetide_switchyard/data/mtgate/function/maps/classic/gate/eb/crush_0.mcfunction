execute unless dimension minecraft:overworld run return 0

# Count this physical shutter separately from any other shutter on the same circuit.
function mtach:gate/operator
function mtach:gate/clear_counts
execute if block 73 78 83 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=73,y=78,z=83,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 73 78 83 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=73,y=78,z=83,dx=0,dy=0,dz=0]
execute if block 73 78 83 #mtgate:air as @a[gamemode=!spectator,x=73,y=78,z=83,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 73 78 84 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=73,y=78,z=84,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 73 78 84 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=73,y=78,z=84,dx=0,dy=0,dz=0]
execute if block 73 78 84 #mtgate:air as @a[gamemode=!spectator,x=73,y=78,z=84,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 73 78 85 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=73,y=78,z=85,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 73 78 85 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=73,y=78,z=85,dx=0,dy=0,dz=0]
execute if block 73 78 85 #mtgate:air as @a[gamemode=!spectator,x=73,y=78,z=85,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 73 79 83 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=73,y=79,z=83,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 73 79 83 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=73,y=79,z=83,dx=0,dy=0,dz=0]
execute if block 73 79 83 #mtgate:air as @a[gamemode=!spectator,x=73,y=79,z=83,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 73 79 84 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=73,y=79,z=84,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 73 79 84 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=73,y=79,z=84,dx=0,dy=0,dz=0]
execute if block 73 79 84 #mtgate:air as @a[gamemode=!spectator,x=73,y=79,z=84,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 73 79 85 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=73,y=79,z=85,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 73 79 85 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=73,y=79,z=85,dx=0,dy=0,dz=0]
execute if block 73 79 85 #mtgate:air as @a[gamemode=!spectator,x=73,y=79,z=85,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 73 80 83 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=73,y=80,z=83,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 73 80 83 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=73,y=80,z=83,dx=0,dy=0,dz=0]
execute if block 73 80 83 #mtgate:air as @a[gamemode=!spectator,x=73,y=80,z=83,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 73 80 84 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=73,y=80,z=84,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 73 80 84 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=73,y=80,z=84,dx=0,dy=0,dz=0]
execute if block 73 80 84 #mtgate:air as @a[gamemode=!spectator,x=73,y=80,z=84,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 73 80 85 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=73,y=80,z=85,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 73 80 85 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=73,y=80,z=85,dx=0,dy=0,dz=0]
execute if block 73 80 85 #mtgate:air as @a[gamemode=!spectator,x=73,y=80,z=85,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if score #gate_owned mtg.sys matches 1 run function mtach:gate/finish
