execute unless dimension minecraft:overworld run return 0

# Count this physical shutter separately from any other shutter on the same circuit.
function mtach:gate/operator
function mtach:gate/clear_counts
execute if block 20 78 52 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=20,y=78,z=52,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 20 78 52 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=20,y=78,z=52,dx=0,dy=0,dz=0]
execute if block 20 78 52 #mtgate:air as @a[gamemode=!spectator,x=20,y=78,z=52,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 20 79 52 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=20,y=79,z=52,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 20 79 52 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=20,y=79,z=52,dx=0,dy=0,dz=0]
execute if block 20 79 52 #mtgate:air as @a[gamemode=!spectator,x=20,y=79,z=52,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 20 80 52 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=20,y=80,z=52,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 20 80 52 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=20,y=80,z=52,dx=0,dy=0,dz=0]
execute if block 20 80 52 #mtgate:air as @a[gamemode=!spectator,x=20,y=80,z=52,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 21 78 52 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=21,y=78,z=52,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 21 78 52 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=21,y=78,z=52,dx=0,dy=0,dz=0]
execute if block 21 78 52 #mtgate:air as @a[gamemode=!spectator,x=21,y=78,z=52,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 21 79 52 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=21,y=79,z=52,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 21 79 52 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=21,y=79,z=52,dx=0,dy=0,dz=0]
execute if block 21 79 52 #mtgate:air as @a[gamemode=!spectator,x=21,y=79,z=52,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 21 80 52 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=21,y=80,z=52,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 21 80 52 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=21,y=80,z=52,dx=0,dy=0,dz=0]
execute if block 21 80 52 #mtgate:air as @a[gamemode=!spectator,x=21,y=80,z=52,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 22 78 52 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=22,y=78,z=52,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 22 78 52 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=22,y=78,z=52,dx=0,dy=0,dz=0]
execute if block 22 78 52 #mtgate:air as @a[gamemode=!spectator,x=22,y=78,z=52,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 22 79 52 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=22,y=79,z=52,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 22 79 52 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=22,y=79,z=52,dx=0,dy=0,dz=0]
execute if block 22 79 52 #mtgate:air as @a[gamemode=!spectator,x=22,y=79,z=52,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 22 80 52 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=22,y=80,z=52,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 22 80 52 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=22,y=80,z=52,dx=0,dy=0,dz=0]
execute if block 22 80 52 #mtgate:air as @a[gamemode=!spectator,x=22,y=80,z=52,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if score #gate_owned mtg.sys matches 1 run function mtach:gate/finish

# Count this physical shutter separately from any other shutter on the same circuit.
function mtach:gate/clear_counts
execute if block 38 78 67 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=38,y=78,z=67,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 38 78 67 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=38,y=78,z=67,dx=0,dy=0,dz=0]
execute if block 38 78 67 #mtgate:air as @a[gamemode=!spectator,x=38,y=78,z=67,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 38 79 67 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=38,y=79,z=67,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 38 79 67 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=38,y=79,z=67,dx=0,dy=0,dz=0]
execute if block 38 79 67 #mtgate:air as @a[gamemode=!spectator,x=38,y=79,z=67,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 38 80 67 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=38,y=80,z=67,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 38 80 67 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=38,y=80,z=67,dx=0,dy=0,dz=0]
execute if block 38 80 67 #mtgate:air as @a[gamemode=!spectator,x=38,y=80,z=67,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 38 81 67 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=38,y=81,z=67,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 38 81 67 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=38,y=81,z=67,dx=0,dy=0,dz=0]
execute if block 38 81 67 #mtgate:air as @a[gamemode=!spectator,x=38,y=81,z=67,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 39 78 67 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=39,y=78,z=67,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 39 78 67 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=39,y=78,z=67,dx=0,dy=0,dz=0]
execute if block 39 78 67 #mtgate:air as @a[gamemode=!spectator,x=39,y=78,z=67,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 39 79 67 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=39,y=79,z=67,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 39 79 67 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=39,y=79,z=67,dx=0,dy=0,dz=0]
execute if block 39 79 67 #mtgate:air as @a[gamemode=!spectator,x=39,y=79,z=67,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 39 80 67 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=39,y=80,z=67,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 39 80 67 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=39,y=80,z=67,dx=0,dy=0,dz=0]
execute if block 39 80 67 #mtgate:air as @a[gamemode=!spectator,x=39,y=80,z=67,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 39 81 67 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=39,y=81,z=67,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 39 81 67 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=39,y=81,z=67,dx=0,dy=0,dz=0]
execute if block 39 81 67 #mtgate:air as @a[gamemode=!spectator,x=39,y=81,z=67,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 40 78 67 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=40,y=78,z=67,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 40 78 67 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=40,y=78,z=67,dx=0,dy=0,dz=0]
execute if block 40 78 67 #mtgate:air as @a[gamemode=!spectator,x=40,y=78,z=67,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 40 79 67 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=40,y=79,z=67,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 40 79 67 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=40,y=79,z=67,dx=0,dy=0,dz=0]
execute if block 40 79 67 #mtgate:air as @a[gamemode=!spectator,x=40,y=79,z=67,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 40 80 67 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=40,y=80,z=67,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 40 80 67 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=40,y=80,z=67,dx=0,dy=0,dz=0]
execute if block 40 80 67 #mtgate:air as @a[gamemode=!spectator,x=40,y=80,z=67,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 40 81 67 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=40,y=81,z=67,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 40 81 67 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=40,y=81,z=67,dx=0,dy=0,dz=0]
execute if block 40 81 67 #mtgate:air as @a[gamemode=!spectator,x=40,y=81,z=67,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 41 78 67 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=41,y=78,z=67,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 41 78 67 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=41,y=78,z=67,dx=0,dy=0,dz=0]
execute if block 41 78 67 #mtgate:air as @a[gamemode=!spectator,x=41,y=78,z=67,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 41 79 67 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=41,y=79,z=67,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 41 79 67 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=41,y=79,z=67,dx=0,dy=0,dz=0]
execute if block 41 79 67 #mtgate:air as @a[gamemode=!spectator,x=41,y=79,z=67,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 41 80 67 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=41,y=80,z=67,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 41 80 67 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=41,y=80,z=67,dx=0,dy=0,dz=0]
execute if block 41 80 67 #mtgate:air as @a[gamemode=!spectator,x=41,y=80,z=67,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 41 81 67 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=41,y=81,z=67,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 41 81 67 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=41,y=81,z=67,dx=0,dy=0,dz=0]
execute if block 41 81 67 #mtgate:air as @a[gamemode=!spectator,x=41,y=81,z=67,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 42 78 67 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=42,y=78,z=67,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 42 78 67 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=42,y=78,z=67,dx=0,dy=0,dz=0]
execute if block 42 78 67 #mtgate:air as @a[gamemode=!spectator,x=42,y=78,z=67,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 42 79 67 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=42,y=79,z=67,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 42 79 67 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=42,y=79,z=67,dx=0,dy=0,dz=0]
execute if block 42 79 67 #mtgate:air as @a[gamemode=!spectator,x=42,y=79,z=67,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 42 80 67 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=42,y=80,z=67,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 42 80 67 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=42,y=80,z=67,dx=0,dy=0,dz=0]
execute if block 42 80 67 #mtgate:air as @a[gamemode=!spectator,x=42,y=80,z=67,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 42 81 67 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=42,y=81,z=67,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 42 81 67 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=42,y=81,z=67,dx=0,dy=0,dz=0]
execute if block 42 81 67 #mtgate:air as @a[gamemode=!spectator,x=42,y=81,z=67,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if score #gate_owned mtg.sys matches 1 run function mtach:gate/finish
