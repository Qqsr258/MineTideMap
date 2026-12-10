execute unless dimension minecraft:overworld run return 0

# Count this physical shutter separately from any other shutter on the same circuit.
function mtach:gate/operator
function mtach:gate/clear_counts
execute if block 28 78 46 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=28,y=78,z=46,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 28 78 46 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=28,y=78,z=46,dx=0,dy=0,dz=0]
execute if block 28 78 46 #mtgate:air as @a[gamemode=!spectator,x=28,y=78,z=46,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 28 78 47 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=28,y=78,z=47,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 28 78 47 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=28,y=78,z=47,dx=0,dy=0,dz=0]
execute if block 28 78 47 #mtgate:air as @a[gamemode=!spectator,x=28,y=78,z=47,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 28 78 48 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=28,y=78,z=48,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 28 78 48 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=28,y=78,z=48,dx=0,dy=0,dz=0]
execute if block 28 78 48 #mtgate:air as @a[gamemode=!spectator,x=28,y=78,z=48,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 28 79 46 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=28,y=79,z=46,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 28 79 46 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=28,y=79,z=46,dx=0,dy=0,dz=0]
execute if block 28 79 46 #mtgate:air as @a[gamemode=!spectator,x=28,y=79,z=46,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 28 79 47 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=28,y=79,z=47,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 28 79 47 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=28,y=79,z=47,dx=0,dy=0,dz=0]
execute if block 28 79 47 #mtgate:air as @a[gamemode=!spectator,x=28,y=79,z=47,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 28 79 48 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=28,y=79,z=48,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 28 79 48 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=28,y=79,z=48,dx=0,dy=0,dz=0]
execute if block 28 79 48 #mtgate:air as @a[gamemode=!spectator,x=28,y=79,z=48,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 28 80 46 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=28,y=80,z=46,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 28 80 46 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=28,y=80,z=46,dx=0,dy=0,dz=0]
execute if block 28 80 46 #mtgate:air as @a[gamemode=!spectator,x=28,y=80,z=46,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 28 80 47 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=28,y=80,z=47,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 28 80 47 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=28,y=80,z=47,dx=0,dy=0,dz=0]
execute if block 28 80 47 #mtgate:air as @a[gamemode=!spectator,x=28,y=80,z=47,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 28 80 48 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=28,y=80,z=48,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 28 80 48 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=28,y=80,z=48,dx=0,dy=0,dz=0]
execute if block 28 80 48 #mtgate:air as @a[gamemode=!spectator,x=28,y=80,z=48,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if score #gate_owned mtg.sys matches 1 run function mtach:gate/finish

# Count this physical shutter separately from any other shutter on the same circuit.
function mtach:gate/clear_counts
execute if block 37 78 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=37,y=78,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 37 78 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=37,y=78,z=34,dx=0,dy=0,dz=0]
execute if block 37 78 34 #mtgate:air as @a[gamemode=!spectator,x=37,y=78,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 37 79 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=37,y=79,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 37 79 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=37,y=79,z=34,dx=0,dy=0,dz=0]
execute if block 37 79 34 #mtgate:air as @a[gamemode=!spectator,x=37,y=79,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 37 80 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=37,y=80,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 37 80 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=37,y=80,z=34,dx=0,dy=0,dz=0]
execute if block 37 80 34 #mtgate:air as @a[gamemode=!spectator,x=37,y=80,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 37 81 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=37,y=81,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 37 81 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=37,y=81,z=34,dx=0,dy=0,dz=0]
execute if block 37 81 34 #mtgate:air as @a[gamemode=!spectator,x=37,y=81,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 37 82 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=37,y=82,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 37 82 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=37,y=82,z=34,dx=0,dy=0,dz=0]
execute if block 37 82 34 #mtgate:air as @a[gamemode=!spectator,x=37,y=82,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 38 78 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=38,y=78,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 38 78 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=38,y=78,z=34,dx=0,dy=0,dz=0]
execute if block 38 78 34 #mtgate:air as @a[gamemode=!spectator,x=38,y=78,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 38 79 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=38,y=79,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 38 79 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=38,y=79,z=34,dx=0,dy=0,dz=0]
execute if block 38 79 34 #mtgate:air as @a[gamemode=!spectator,x=38,y=79,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 38 80 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=38,y=80,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 38 80 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=38,y=80,z=34,dx=0,dy=0,dz=0]
execute if block 38 80 34 #mtgate:air as @a[gamemode=!spectator,x=38,y=80,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 38 81 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=38,y=81,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 38 81 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=38,y=81,z=34,dx=0,dy=0,dz=0]
execute if block 38 81 34 #mtgate:air as @a[gamemode=!spectator,x=38,y=81,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 38 82 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=38,y=82,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 38 82 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=38,y=82,z=34,dx=0,dy=0,dz=0]
execute if block 38 82 34 #mtgate:air as @a[gamemode=!spectator,x=38,y=82,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 39 78 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=39,y=78,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 39 78 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=39,y=78,z=34,dx=0,dy=0,dz=0]
execute if block 39 78 34 #mtgate:air as @a[gamemode=!spectator,x=39,y=78,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 39 79 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=39,y=79,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 39 79 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=39,y=79,z=34,dx=0,dy=0,dz=0]
execute if block 39 79 34 #mtgate:air as @a[gamemode=!spectator,x=39,y=79,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 39 80 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=39,y=80,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 39 80 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=39,y=80,z=34,dx=0,dy=0,dz=0]
execute if block 39 80 34 #mtgate:air as @a[gamemode=!spectator,x=39,y=80,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 39 81 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=39,y=81,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 39 81 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=39,y=81,z=34,dx=0,dy=0,dz=0]
execute if block 39 81 34 #mtgate:air as @a[gamemode=!spectator,x=39,y=81,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 39 82 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=39,y=82,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 39 82 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=39,y=82,z=34,dx=0,dy=0,dz=0]
execute if block 39 82 34 #mtgate:air as @a[gamemode=!spectator,x=39,y=82,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 40 78 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=40,y=78,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 40 78 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=40,y=78,z=34,dx=0,dy=0,dz=0]
execute if block 40 78 34 #mtgate:air as @a[gamemode=!spectator,x=40,y=78,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 40 79 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=40,y=79,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 40 79 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=40,y=79,z=34,dx=0,dy=0,dz=0]
execute if block 40 79 34 #mtgate:air as @a[gamemode=!spectator,x=40,y=79,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 40 80 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=40,y=80,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 40 80 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=40,y=80,z=34,dx=0,dy=0,dz=0]
execute if block 40 80 34 #mtgate:air as @a[gamemode=!spectator,x=40,y=80,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 40 81 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=40,y=81,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 40 81 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=40,y=81,z=34,dx=0,dy=0,dz=0]
execute if block 40 81 34 #mtgate:air as @a[gamemode=!spectator,x=40,y=81,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 40 82 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=40,y=82,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 40 82 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=40,y=82,z=34,dx=0,dy=0,dz=0]
execute if block 40 82 34 #mtgate:air as @a[gamemode=!spectator,x=40,y=82,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 41 78 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=41,y=78,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 41 78 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=41,y=78,z=34,dx=0,dy=0,dz=0]
execute if block 41 78 34 #mtgate:air as @a[gamemode=!spectator,x=41,y=78,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 41 79 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=41,y=79,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 41 79 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=41,y=79,z=34,dx=0,dy=0,dz=0]
execute if block 41 79 34 #mtgate:air as @a[gamemode=!spectator,x=41,y=79,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 41 80 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=41,y=80,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 41 80 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=41,y=80,z=34,dx=0,dy=0,dz=0]
execute if block 41 80 34 #mtgate:air as @a[gamemode=!spectator,x=41,y=80,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 41 81 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=41,y=81,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 41 81 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=41,y=81,z=34,dx=0,dy=0,dz=0]
execute if block 41 81 34 #mtgate:air as @a[gamemode=!spectator,x=41,y=81,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 41 82 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=41,y=82,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 41 82 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=41,y=82,z=34,dx=0,dy=0,dz=0]
execute if block 41 82 34 #mtgate:air as @a[gamemode=!spectator,x=41,y=82,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 42 78 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=42,y=78,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 42 78 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=42,y=78,z=34,dx=0,dy=0,dz=0]
execute if block 42 78 34 #mtgate:air as @a[gamemode=!spectator,x=42,y=78,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 42 79 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=42,y=79,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 42 79 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=42,y=79,z=34,dx=0,dy=0,dz=0]
execute if block 42 79 34 #mtgate:air as @a[gamemode=!spectator,x=42,y=79,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 42 80 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=42,y=80,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 42 80 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=42,y=80,z=34,dx=0,dy=0,dz=0]
execute if block 42 80 34 #mtgate:air as @a[gamemode=!spectator,x=42,y=80,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 42 81 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=42,y=81,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 42 81 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=42,y=81,z=34,dx=0,dy=0,dz=0]
execute if block 42 81 34 #mtgate:air as @a[gamemode=!spectator,x=42,y=81,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 42 82 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=42,y=82,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 42 82 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=42,y=82,z=34,dx=0,dy=0,dz=0]
execute if block 42 82 34 #mtgate:air as @a[gamemode=!spectator,x=42,y=82,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 43 78 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=43,y=78,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 43 78 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=43,y=78,z=34,dx=0,dy=0,dz=0]
execute if block 43 78 34 #mtgate:air as @a[gamemode=!spectator,x=43,y=78,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 43 79 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=43,y=79,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 43 79 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=43,y=79,z=34,dx=0,dy=0,dz=0]
execute if block 43 79 34 #mtgate:air as @a[gamemode=!spectator,x=43,y=79,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 43 80 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=43,y=80,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 43 80 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=43,y=80,z=34,dx=0,dy=0,dz=0]
execute if block 43 80 34 #mtgate:air as @a[gamemode=!spectator,x=43,y=80,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 43 81 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=43,y=81,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 43 81 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=43,y=81,z=34,dx=0,dy=0,dz=0]
execute if block 43 81 34 #mtgate:air as @a[gamemode=!spectator,x=43,y=81,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 43 82 34 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=43,y=82,z=34,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 43 82 34 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=43,y=82,z=34,dx=0,dy=0,dz=0]
execute if block 43 82 34 #mtgate:air as @a[gamemode=!spectator,x=43,y=82,z=34,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if score #gate_owned mtg.sys matches 1 run function mtach:gate/finish
