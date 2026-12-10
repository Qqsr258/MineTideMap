execute unless dimension minecraft:overworld run return 0

# Count this physical shutter separately from any other shutter on the same circuit.
function mtach:gate/operator
function mtach:gate/clear_counts
execute if block 76 78 106 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=76,y=78,z=106,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 76 78 106 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=76,y=78,z=106,dx=0,dy=0,dz=0]
execute if block 76 78 106 #mtgate:air as @a[gamemode=!spectator,x=76,y=78,z=106,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 76 78 107 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=76,y=78,z=107,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 76 78 107 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=76,y=78,z=107,dx=0,dy=0,dz=0]
execute if block 76 78 107 #mtgate:air as @a[gamemode=!spectator,x=76,y=78,z=107,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 76 78 108 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=76,y=78,z=108,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 76 78 108 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=76,y=78,z=108,dx=0,dy=0,dz=0]
execute if block 76 78 108 #mtgate:air as @a[gamemode=!spectator,x=76,y=78,z=108,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 76 79 106 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=76,y=79,z=106,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 76 79 106 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=76,y=79,z=106,dx=0,dy=0,dz=0]
execute if block 76 79 106 #mtgate:air as @a[gamemode=!spectator,x=76,y=79,z=106,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 76 79 107 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=76,y=79,z=107,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 76 79 107 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=76,y=79,z=107,dx=0,dy=0,dz=0]
execute if block 76 79 107 #mtgate:air as @a[gamemode=!spectator,x=76,y=79,z=107,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 76 79 108 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=76,y=79,z=108,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 76 79 108 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=76,y=79,z=108,dx=0,dy=0,dz=0]
execute if block 76 79 108 #mtgate:air as @a[gamemode=!spectator,x=76,y=79,z=108,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 76 80 106 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=76,y=80,z=106,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 76 80 106 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=76,y=80,z=106,dx=0,dy=0,dz=0]
execute if block 76 80 106 #mtgate:air as @a[gamemode=!spectator,x=76,y=80,z=106,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 76 80 107 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=76,y=80,z=107,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 76 80 107 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=76,y=80,z=107,dx=0,dy=0,dz=0]
execute if block 76 80 107 #mtgate:air as @a[gamemode=!spectator,x=76,y=80,z=107,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 76 80 108 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=76,y=80,z=108,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 76 80 108 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=76,y=80,z=108,dx=0,dy=0,dz=0]
execute if block 76 80 108 #mtgate:air as @a[gamemode=!spectator,x=76,y=80,z=108,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if score #gate_owned mtg.sys matches 1 run function mtach:gate/finish

# Count this physical shutter separately from any other shutter on the same circuit.
function mtach:gate/clear_counts
execute if block 61 78 86 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=61,y=78,z=86,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 61 78 86 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=61,y=78,z=86,dx=0,dy=0,dz=0]
execute if block 61 78 86 #mtgate:air as @a[gamemode=!spectator,x=61,y=78,z=86,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 61 78 87 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=61,y=78,z=87,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 61 78 87 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=61,y=78,z=87,dx=0,dy=0,dz=0]
execute if block 61 78 87 #mtgate:air as @a[gamemode=!spectator,x=61,y=78,z=87,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 61 78 88 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=61,y=78,z=88,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 61 78 88 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=61,y=78,z=88,dx=0,dy=0,dz=0]
execute if block 61 78 88 #mtgate:air as @a[gamemode=!spectator,x=61,y=78,z=88,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 61 78 89 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=61,y=78,z=89,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 61 78 89 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=61,y=78,z=89,dx=0,dy=0,dz=0]
execute if block 61 78 89 #mtgate:air as @a[gamemode=!spectator,x=61,y=78,z=89,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 61 78 90 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=61,y=78,z=90,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 61 78 90 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=61,y=78,z=90,dx=0,dy=0,dz=0]
execute if block 61 78 90 #mtgate:air as @a[gamemode=!spectator,x=61,y=78,z=90,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 61 79 86 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=61,y=79,z=86,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 61 79 86 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=61,y=79,z=86,dx=0,dy=0,dz=0]
execute if block 61 79 86 #mtgate:air as @a[gamemode=!spectator,x=61,y=79,z=86,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 61 79 87 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=61,y=79,z=87,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 61 79 87 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=61,y=79,z=87,dx=0,dy=0,dz=0]
execute if block 61 79 87 #mtgate:air as @a[gamemode=!spectator,x=61,y=79,z=87,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 61 79 88 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=61,y=79,z=88,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 61 79 88 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=61,y=79,z=88,dx=0,dy=0,dz=0]
execute if block 61 79 88 #mtgate:air as @a[gamemode=!spectator,x=61,y=79,z=88,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 61 79 89 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=61,y=79,z=89,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 61 79 89 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=61,y=79,z=89,dx=0,dy=0,dz=0]
execute if block 61 79 89 #mtgate:air as @a[gamemode=!spectator,x=61,y=79,z=89,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 61 79 90 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=61,y=79,z=90,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 61 79 90 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=61,y=79,z=90,dx=0,dy=0,dz=0]
execute if block 61 79 90 #mtgate:air as @a[gamemode=!spectator,x=61,y=79,z=90,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 61 80 86 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=61,y=80,z=86,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 61 80 86 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=61,y=80,z=86,dx=0,dy=0,dz=0]
execute if block 61 80 86 #mtgate:air as @a[gamemode=!spectator,x=61,y=80,z=86,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 61 80 87 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=61,y=80,z=87,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 61 80 87 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=61,y=80,z=87,dx=0,dy=0,dz=0]
execute if block 61 80 87 #mtgate:air as @a[gamemode=!spectator,x=61,y=80,z=87,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 61 80 88 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=61,y=80,z=88,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 61 80 88 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=61,y=80,z=88,dx=0,dy=0,dz=0]
execute if block 61 80 88 #mtgate:air as @a[gamemode=!spectator,x=61,y=80,z=88,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 61 80 89 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=61,y=80,z=89,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 61 80 89 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=61,y=80,z=89,dx=0,dy=0,dz=0]
execute if block 61 80 89 #mtgate:air as @a[gamemode=!spectator,x=61,y=80,z=89,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 61 80 90 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=61,y=80,z=90,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 61 80 90 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=61,y=80,z=90,dx=0,dy=0,dz=0]
execute if block 61 80 90 #mtgate:air as @a[gamemode=!spectator,x=61,y=80,z=90,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 61 81 86 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=61,y=81,z=86,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 61 81 86 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=61,y=81,z=86,dx=0,dy=0,dz=0]
execute if block 61 81 86 #mtgate:air as @a[gamemode=!spectator,x=61,y=81,z=86,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 61 81 87 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=61,y=81,z=87,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 61 81 87 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=61,y=81,z=87,dx=0,dy=0,dz=0]
execute if block 61 81 87 #mtgate:air as @a[gamemode=!spectator,x=61,y=81,z=87,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 61 81 88 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=61,y=81,z=88,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 61 81 88 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=61,y=81,z=88,dx=0,dy=0,dz=0]
execute if block 61 81 88 #mtgate:air as @a[gamemode=!spectator,x=61,y=81,z=88,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 61 81 89 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=61,y=81,z=89,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 61 81 89 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=61,y=81,z=89,dx=0,dy=0,dz=0]
execute if block 61 81 89 #mtgate:air as @a[gamemode=!spectator,x=61,y=81,z=89,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if block 61 81 90 #mtgate:air as @e[type=#mttide:runners,tag=mt_tide,tag=!mtn.station,x=61,y=81,z=90,dx=0,dy=0,dz=0] at @s run function mttide:loot/crush
execute if block 61 81 90 #mtgate:air run kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,x=61,y=81,z=90,dx=0,dy=0,dz=0]
execute if block 61 81 90 #mtgate:air as @a[gamemode=!spectator,x=61,y=81,z=90,dx=0,dy=0,dz=0] run function mtach:gate/kill_player
execute if score #gate_owned mtg.sys matches 1 run function mtach:gate/finish
