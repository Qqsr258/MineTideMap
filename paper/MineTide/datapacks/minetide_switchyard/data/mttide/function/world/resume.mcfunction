execute if score #phase mtg.match = #phase mtg.match unless score #phase mtg.match matches 1 run return 0
scoreboard players set #resume mt.wave 200
execute unless score #total mt.wave matches 1.. run function mttide:world/legacy_quota
function mttide:world/split_quota
execute if score #phase mtg.match matches 1 run function mttide:world/strength
execute as @e[type=minecraft:husk,tag=mt_tide,tag=!mt_fixed_runner,distance=0..] if score @s mt.id = #round mt.wave at @s run function mttide:mob/migrate
execute as @e[type=minecraft:husk,tag=mt_tide,tag=mt_fixed_runner,tag=!mt.husk_gear,nbt=!{Health:0f},distance=0..] if score @s mt.id = #round mt.wave at @s run function mttide:mob/strength
scoreboard players operation #expected mt.wave = #alive mt.wave
execute if score #c0_0 mt.hold matches 1 run forceload add 0 0
execute unless score #c0_0 mt.hold matches 1 store success score #c0_0 mt.hold run forceload add 0 0
execute if score #c0_1 mt.hold matches 1 run forceload add 0 16
execute unless score #c0_1 mt.hold matches 1 store success score #c0_1 mt.hold run forceload add 0 16
execute if score #c0_2 mt.hold matches 1 run forceload add 0 32
execute unless score #c0_2 mt.hold matches 1 store success score #c0_2 mt.hold run forceload add 0 32
execute if score #c0_3 mt.hold matches 1 run forceload add 0 48
execute unless score #c0_3 mt.hold matches 1 store success score #c0_3 mt.hold run forceload add 0 48
execute if score #c0_4 mt.hold matches 1 run forceload add 0 64
execute unless score #c0_4 mt.hold matches 1 store success score #c0_4 mt.hold run forceload add 0 64
execute if score #c0_5 mt.hold matches 1 run forceload add 0 80
execute unless score #c0_5 mt.hold matches 1 store success score #c0_5 mt.hold run forceload add 0 80
execute if score #c0_6 mt.hold matches 1 run forceload add 0 96
execute unless score #c0_6 mt.hold matches 1 store success score #c0_6 mt.hold run forceload add 0 96
execute if score #c0_7 mt.hold matches 1 run forceload add 0 112
execute unless score #c0_7 mt.hold matches 1 store success score #c0_7 mt.hold run forceload add 0 112
execute if score #c1_0 mt.hold matches 1 run forceload add 16 0
execute unless score #c1_0 mt.hold matches 1 store success score #c1_0 mt.hold run forceload add 16 0
execute if score #c1_1 mt.hold matches 1 run forceload add 16 16
execute unless score #c1_1 mt.hold matches 1 store success score #c1_1 mt.hold run forceload add 16 16
execute if score #c1_2 mt.hold matches 1 run forceload add 16 32
execute unless score #c1_2 mt.hold matches 1 store success score #c1_2 mt.hold run forceload add 16 32
execute if score #c1_3 mt.hold matches 1 run forceload add 16 48
execute unless score #c1_3 mt.hold matches 1 store success score #c1_3 mt.hold run forceload add 16 48
execute if score #c1_4 mt.hold matches 1 run forceload add 16 64
execute unless score #c1_4 mt.hold matches 1 store success score #c1_4 mt.hold run forceload add 16 64
execute if score #c1_5 mt.hold matches 1 run forceload add 16 80
execute unless score #c1_5 mt.hold matches 1 store success score #c1_5 mt.hold run forceload add 16 80
execute if score #c1_6 mt.hold matches 1 run forceload add 16 96
execute unless score #c1_6 mt.hold matches 1 store success score #c1_6 mt.hold run forceload add 16 96
execute if score #c1_7 mt.hold matches 1 run forceload add 16 112
execute unless score #c1_7 mt.hold matches 1 store success score #c1_7 mt.hold run forceload add 16 112
execute if score #c2_0 mt.hold matches 1 run forceload add 32 0
execute unless score #c2_0 mt.hold matches 1 store success score #c2_0 mt.hold run forceload add 32 0
execute if score #c2_1 mt.hold matches 1 run forceload add 32 16
execute unless score #c2_1 mt.hold matches 1 store success score #c2_1 mt.hold run forceload add 32 16
execute if score #c2_2 mt.hold matches 1 run forceload add 32 32
execute unless score #c2_2 mt.hold matches 1 store success score #c2_2 mt.hold run forceload add 32 32
execute if score #c2_3 mt.hold matches 1 run forceload add 32 48
execute unless score #c2_3 mt.hold matches 1 store success score #c2_3 mt.hold run forceload add 32 48
execute if score #c2_4 mt.hold matches 1 run forceload add 32 64
execute unless score #c2_4 mt.hold matches 1 store success score #c2_4 mt.hold run forceload add 32 64
execute if score #c2_5 mt.hold matches 1 run forceload add 32 80
execute unless score #c2_5 mt.hold matches 1 store success score #c2_5 mt.hold run forceload add 32 80
execute if score #c2_6 mt.hold matches 1 run forceload add 32 96
execute unless score #c2_6 mt.hold matches 1 store success score #c2_6 mt.hold run forceload add 32 96
execute if score #c2_7 mt.hold matches 1 run forceload add 32 112
execute unless score #c2_7 mt.hold matches 1 store success score #c2_7 mt.hold run forceload add 32 112
execute if score #c3_0 mt.hold matches 1 run forceload add 48 0
execute unless score #c3_0 mt.hold matches 1 store success score #c3_0 mt.hold run forceload add 48 0
execute if score #c3_1 mt.hold matches 1 run forceload add 48 16
execute unless score #c3_1 mt.hold matches 1 store success score #c3_1 mt.hold run forceload add 48 16
execute if score #c3_2 mt.hold matches 1 run forceload add 48 32
execute unless score #c3_2 mt.hold matches 1 store success score #c3_2 mt.hold run forceload add 48 32
execute if score #c3_3 mt.hold matches 1 run forceload add 48 48
execute unless score #c3_3 mt.hold matches 1 store success score #c3_3 mt.hold run forceload add 48 48
execute if score #c3_4 mt.hold matches 1 run forceload add 48 64
execute unless score #c3_4 mt.hold matches 1 store success score #c3_4 mt.hold run forceload add 48 64
execute if score #c3_5 mt.hold matches 1 run forceload add 48 80
execute unless score #c3_5 mt.hold matches 1 store success score #c3_5 mt.hold run forceload add 48 80
execute if score #c3_6 mt.hold matches 1 run forceload add 48 96
execute unless score #c3_6 mt.hold matches 1 store success score #c3_6 mt.hold run forceload add 48 96
execute if score #c3_7 mt.hold matches 1 run forceload add 48 112
execute unless score #c3_7 mt.hold matches 1 store success score #c3_7 mt.hold run forceload add 48 112
execute if score #c4_0 mt.hold matches 1 run forceload add 64 0
execute unless score #c4_0 mt.hold matches 1 store success score #c4_0 mt.hold run forceload add 64 0
execute if score #c4_1 mt.hold matches 1 run forceload add 64 16
execute unless score #c4_1 mt.hold matches 1 store success score #c4_1 mt.hold run forceload add 64 16
execute if score #c4_2 mt.hold matches 1 run forceload add 64 32
execute unless score #c4_2 mt.hold matches 1 store success score #c4_2 mt.hold run forceload add 64 32
execute if score #c4_3 mt.hold matches 1 run forceload add 64 48
execute unless score #c4_3 mt.hold matches 1 store success score #c4_3 mt.hold run forceload add 64 48
execute if score #c4_4 mt.hold matches 1 run forceload add 64 64
execute unless score #c4_4 mt.hold matches 1 store success score #c4_4 mt.hold run forceload add 64 64
execute if score #c4_5 mt.hold matches 1 run forceload add 64 80
execute unless score #c4_5 mt.hold matches 1 store success score #c4_5 mt.hold run forceload add 64 80
execute if score #c4_6 mt.hold matches 1 run forceload add 64 96
execute unless score #c4_6 mt.hold matches 1 store success score #c4_6 mt.hold run forceload add 64 96
execute if score #c4_7 mt.hold matches 1 run forceload add 64 112
execute unless score #c4_7 mt.hold matches 1 store success score #c4_7 mt.hold run forceload add 64 112
execute if score #c5_0 mt.hold matches 1 run forceload add 80 0
execute unless score #c5_0 mt.hold matches 1 store success score #c5_0 mt.hold run forceload add 80 0
execute if score #c5_1 mt.hold matches 1 run forceload add 80 16
execute unless score #c5_1 mt.hold matches 1 store success score #c5_1 mt.hold run forceload add 80 16
execute if score #c5_2 mt.hold matches 1 run forceload add 80 32
execute unless score #c5_2 mt.hold matches 1 store success score #c5_2 mt.hold run forceload add 80 32
execute if score #c5_3 mt.hold matches 1 run forceload add 80 48
execute unless score #c5_3 mt.hold matches 1 store success score #c5_3 mt.hold run forceload add 80 48
execute if score #c5_4 mt.hold matches 1 run forceload add 80 64
execute unless score #c5_4 mt.hold matches 1 store success score #c5_4 mt.hold run forceload add 80 64
execute if score #c5_5 mt.hold matches 1 run forceload add 80 80
execute unless score #c5_5 mt.hold matches 1 store success score #c5_5 mt.hold run forceload add 80 80
execute if score #c5_6 mt.hold matches 1 run forceload add 80 96
execute unless score #c5_6 mt.hold matches 1 store success score #c5_6 mt.hold run forceload add 80 96
execute if score #c5_7 mt.hold matches 1 run forceload add 80 112
execute unless score #c5_7 mt.hold matches 1 store success score #c5_7 mt.hold run forceload add 80 112
execute if score #c6_0 mt.hold matches 1 run forceload add 96 0
execute unless score #c6_0 mt.hold matches 1 store success score #c6_0 mt.hold run forceload add 96 0
execute if score #c6_1 mt.hold matches 1 run forceload add 96 16
execute unless score #c6_1 mt.hold matches 1 store success score #c6_1 mt.hold run forceload add 96 16
execute if score #c6_2 mt.hold matches 1 run forceload add 96 32
execute unless score #c6_2 mt.hold matches 1 store success score #c6_2 mt.hold run forceload add 96 32
execute if score #c6_3 mt.hold matches 1 run forceload add 96 48
execute unless score #c6_3 mt.hold matches 1 store success score #c6_3 mt.hold run forceload add 96 48
execute if score #c6_4 mt.hold matches 1 run forceload add 96 64
execute unless score #c6_4 mt.hold matches 1 store success score #c6_4 mt.hold run forceload add 96 64
execute if score #c6_5 mt.hold matches 1 run forceload add 96 80
execute unless score #c6_5 mt.hold matches 1 store success score #c6_5 mt.hold run forceload add 96 80
execute if score #c6_6 mt.hold matches 1 run forceload add 96 96
execute unless score #c6_6 mt.hold matches 1 store success score #c6_6 mt.hold run forceload add 96 96
execute if score #c6_7 mt.hold matches 1 run forceload add 96 112
execute unless score #c6_7 mt.hold matches 1 store success score #c6_7 mt.hold run forceload add 96 112
execute if score #c7_0 mt.hold matches 1 run forceload add 112 0
execute unless score #c7_0 mt.hold matches 1 store success score #c7_0 mt.hold run forceload add 112 0
execute if score #c7_1 mt.hold matches 1 run forceload add 112 16
execute unless score #c7_1 mt.hold matches 1 store success score #c7_1 mt.hold run forceload add 112 16
execute if score #c7_2 mt.hold matches 1 run forceload add 112 32
execute unless score #c7_2 mt.hold matches 1 store success score #c7_2 mt.hold run forceload add 112 32
execute if score #c7_3 mt.hold matches 1 run forceload add 112 48
execute unless score #c7_3 mt.hold matches 1 store success score #c7_3 mt.hold run forceload add 112 48
execute if score #c7_4 mt.hold matches 1 run forceload add 112 64
execute unless score #c7_4 mt.hold matches 1 store success score #c7_4 mt.hold run forceload add 112 64
execute if score #c7_5 mt.hold matches 1 run forceload add 112 80
execute unless score #c7_5 mt.hold matches 1 store success score #c7_5 mt.hold run forceload add 112 80
execute if score #c7_6 mt.hold matches 1 run forceload add 112 96
execute unless score #c7_6 mt.hold matches 1 store success score #c7_6 mt.hold run forceload add 112 96
execute if score #c7_7 mt.hold matches 1 run forceload add 112 112
execute unless score #c7_7 mt.hold matches 1 store success score #c7_7 mt.hold run forceload add 112 112
