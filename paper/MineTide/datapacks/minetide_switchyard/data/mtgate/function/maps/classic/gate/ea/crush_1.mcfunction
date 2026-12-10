execute unless dimension minecraft:overworld run return 0

# Count this physical shutter separately from any other shutter on the same circuit.
function mtach:gate/operator
function mtach:gate/clear_counts
execute if block 80 78 100 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=80,y=78,z=100,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 80 78 100 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=80,y=78,z=100,dx=0,dy=0,dz=0]
execute if block 80 78 100 #mtgate:air as @a[gamemode=!spectator,x=80,y=78,z=100,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 80 79 100 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=80,y=79,z=100,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 80 79 100 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=80,y=79,z=100,dx=0,dy=0,dz=0]
execute if block 80 79 100 #mtgate:air as @a[gamemode=!spectator,x=80,y=79,z=100,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 80 80 100 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=80,y=80,z=100,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 80 80 100 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=80,y=80,z=100,dx=0,dy=0,dz=0]
execute if block 80 80 100 #mtgate:air as @a[gamemode=!spectator,x=80,y=80,z=100,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 81 78 100 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=81,y=78,z=100,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 81 78 100 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=81,y=78,z=100,dx=0,dy=0,dz=0]
execute if block 81 78 100 #mtgate:air as @a[gamemode=!spectator,x=81,y=78,z=100,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 81 79 100 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=81,y=79,z=100,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 81 79 100 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=81,y=79,z=100,dx=0,dy=0,dz=0]
execute if block 81 79 100 #mtgate:air as @a[gamemode=!spectator,x=81,y=79,z=100,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 81 80 100 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=81,y=80,z=100,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 81 80 100 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=81,y=80,z=100,dx=0,dy=0,dz=0]
execute if block 81 80 100 #mtgate:air as @a[gamemode=!spectator,x=81,y=80,z=100,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 82 78 100 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=82,y=78,z=100,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 82 78 100 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=82,y=78,z=100,dx=0,dy=0,dz=0]
execute if block 82 78 100 #mtgate:air as @a[gamemode=!spectator,x=82,y=78,z=100,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 82 79 100 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=82,y=79,z=100,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 82 79 100 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=82,y=79,z=100,dx=0,dy=0,dz=0]
execute if block 82 79 100 #mtgate:air as @a[gamemode=!spectator,x=82,y=79,z=100,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 82 80 100 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=82,y=80,z=100,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 82 80 100 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=82,y=80,z=100,dx=0,dy=0,dz=0]
execute if block 82 80 100 #mtgate:air as @a[gamemode=!spectator,x=82,y=80,z=100,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if score #gate_owned mtg.sys matches 1 run function mtach:gate/finish

# Count this physical shutter separately from any other shutter on the same circuit.
function mtach:gate/clear_counts
execute if block 94 78 85 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=78,z=85,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 78 85 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=78,z=85,dx=0,dy=0,dz=0]
execute if block 94 78 85 #mtgate:air as @a[gamemode=!spectator,x=94,y=78,z=85,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 78 86 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=78,z=86,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 78 86 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=78,z=86,dx=0,dy=0,dz=0]
execute if block 94 78 86 #mtgate:air as @a[gamemode=!spectator,x=94,y=78,z=86,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 78 87 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=78,z=87,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 78 87 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=78,z=87,dx=0,dy=0,dz=0]
execute if block 94 78 87 #mtgate:air as @a[gamemode=!spectator,x=94,y=78,z=87,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 78 88 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=78,z=88,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 78 88 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=78,z=88,dx=0,dy=0,dz=0]
execute if block 94 78 88 #mtgate:air as @a[gamemode=!spectator,x=94,y=78,z=88,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 78 89 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=78,z=89,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 78 89 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=78,z=89,dx=0,dy=0,dz=0]
execute if block 94 78 89 #mtgate:air as @a[gamemode=!spectator,x=94,y=78,z=89,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 78 90 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=78,z=90,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 78 90 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=78,z=90,dx=0,dy=0,dz=0]
execute if block 94 78 90 #mtgate:air as @a[gamemode=!spectator,x=94,y=78,z=90,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 78 91 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=78,z=91,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 78 91 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=78,z=91,dx=0,dy=0,dz=0]
execute if block 94 78 91 #mtgate:air as @a[gamemode=!spectator,x=94,y=78,z=91,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 79 85 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=79,z=85,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 79 85 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=79,z=85,dx=0,dy=0,dz=0]
execute if block 94 79 85 #mtgate:air as @a[gamemode=!spectator,x=94,y=79,z=85,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 79 86 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=79,z=86,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 79 86 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=79,z=86,dx=0,dy=0,dz=0]
execute if block 94 79 86 #mtgate:air as @a[gamemode=!spectator,x=94,y=79,z=86,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 79 87 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=79,z=87,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 79 87 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=79,z=87,dx=0,dy=0,dz=0]
execute if block 94 79 87 #mtgate:air as @a[gamemode=!spectator,x=94,y=79,z=87,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 79 88 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=79,z=88,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 79 88 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=79,z=88,dx=0,dy=0,dz=0]
execute if block 94 79 88 #mtgate:air as @a[gamemode=!spectator,x=94,y=79,z=88,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 79 89 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=79,z=89,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 79 89 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=79,z=89,dx=0,dy=0,dz=0]
execute if block 94 79 89 #mtgate:air as @a[gamemode=!spectator,x=94,y=79,z=89,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 79 90 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=79,z=90,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 79 90 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=79,z=90,dx=0,dy=0,dz=0]
execute if block 94 79 90 #mtgate:air as @a[gamemode=!spectator,x=94,y=79,z=90,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 79 91 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=79,z=91,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 79 91 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=79,z=91,dx=0,dy=0,dz=0]
execute if block 94 79 91 #mtgate:air as @a[gamemode=!spectator,x=94,y=79,z=91,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 80 85 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=80,z=85,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 80 85 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=80,z=85,dx=0,dy=0,dz=0]
execute if block 94 80 85 #mtgate:air as @a[gamemode=!spectator,x=94,y=80,z=85,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 80 86 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=80,z=86,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 80 86 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=80,z=86,dx=0,dy=0,dz=0]
execute if block 94 80 86 #mtgate:air as @a[gamemode=!spectator,x=94,y=80,z=86,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 80 87 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=80,z=87,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 80 87 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=80,z=87,dx=0,dy=0,dz=0]
execute if block 94 80 87 #mtgate:air as @a[gamemode=!spectator,x=94,y=80,z=87,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 80 88 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=80,z=88,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 80 88 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=80,z=88,dx=0,dy=0,dz=0]
execute if block 94 80 88 #mtgate:air as @a[gamemode=!spectator,x=94,y=80,z=88,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 80 89 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=80,z=89,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 80 89 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=80,z=89,dx=0,dy=0,dz=0]
execute if block 94 80 89 #mtgate:air as @a[gamemode=!spectator,x=94,y=80,z=89,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 80 90 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=80,z=90,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 80 90 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=80,z=90,dx=0,dy=0,dz=0]
execute if block 94 80 90 #mtgate:air as @a[gamemode=!spectator,x=94,y=80,z=90,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 80 91 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=80,z=91,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 80 91 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=80,z=91,dx=0,dy=0,dz=0]
execute if block 94 80 91 #mtgate:air as @a[gamemode=!spectator,x=94,y=80,z=91,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 81 85 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=81,z=85,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 81 85 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=81,z=85,dx=0,dy=0,dz=0]
execute if block 94 81 85 #mtgate:air as @a[gamemode=!spectator,x=94,y=81,z=85,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 81 86 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=81,z=86,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 81 86 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=81,z=86,dx=0,dy=0,dz=0]
execute if block 94 81 86 #mtgate:air as @a[gamemode=!spectator,x=94,y=81,z=86,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 81 87 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=81,z=87,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 81 87 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=81,z=87,dx=0,dy=0,dz=0]
execute if block 94 81 87 #mtgate:air as @a[gamemode=!spectator,x=94,y=81,z=87,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 81 88 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=81,z=88,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 81 88 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=81,z=88,dx=0,dy=0,dz=0]
execute if block 94 81 88 #mtgate:air as @a[gamemode=!spectator,x=94,y=81,z=88,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 81 89 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=81,z=89,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 81 89 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=81,z=89,dx=0,dy=0,dz=0]
execute if block 94 81 89 #mtgate:air as @a[gamemode=!spectator,x=94,y=81,z=89,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 81 90 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=81,z=90,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 81 90 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=81,z=90,dx=0,dy=0,dz=0]
execute if block 94 81 90 #mtgate:air as @a[gamemode=!spectator,x=94,y=81,z=90,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 81 91 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=81,z=91,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 81 91 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=81,z=91,dx=0,dy=0,dz=0]
execute if block 94 81 91 #mtgate:air as @a[gamemode=!spectator,x=94,y=81,z=91,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 82 85 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=82,z=85,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 82 85 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=82,z=85,dx=0,dy=0,dz=0]
execute if block 94 82 85 #mtgate:air as @a[gamemode=!spectator,x=94,y=82,z=85,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 82 86 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=82,z=86,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 82 86 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=82,z=86,dx=0,dy=0,dz=0]
execute if block 94 82 86 #mtgate:air as @a[gamemode=!spectator,x=94,y=82,z=86,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 82 87 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=82,z=87,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 82 87 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=82,z=87,dx=0,dy=0,dz=0]
execute if block 94 82 87 #mtgate:air as @a[gamemode=!spectator,x=94,y=82,z=87,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 82 88 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=82,z=88,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 82 88 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=82,z=88,dx=0,dy=0,dz=0]
execute if block 94 82 88 #mtgate:air as @a[gamemode=!spectator,x=94,y=82,z=88,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 82 89 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=82,z=89,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 82 89 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=82,z=89,dx=0,dy=0,dz=0]
execute if block 94 82 89 #mtgate:air as @a[gamemode=!spectator,x=94,y=82,z=89,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 82 90 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=82,z=90,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 82 90 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=82,z=90,dx=0,dy=0,dz=0]
execute if block 94 82 90 #mtgate:air as @a[gamemode=!spectator,x=94,y=82,z=90,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 94 82 91 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=94,y=82,z=91,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 94 82 91 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=94,y=82,z=91,dx=0,dy=0,dz=0]
execute if block 94 82 91 #mtgate:air as @a[gamemode=!spectator,x=94,y=82,z=91,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if score #gate_owned mtg.sys matches 1 run function mtach:gate/finish
