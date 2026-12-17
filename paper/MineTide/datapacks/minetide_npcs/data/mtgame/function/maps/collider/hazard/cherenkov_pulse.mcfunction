execute positioned 64.0 72.0 64.0 run playsound minecraft:block.beacon.power_select master @a[distance=..110] ~ ~ ~ 1.0 1.3
particle minecraft:reverse_portal 64.0 72.0 64.0 8 2.5 8 0.08 120 force
particle minecraft:end_rod 64.0 71.0 64.0 10 1.8 10 0.04 80 force
execute positioned 64.0 70.0 64.0 as @a[tag=mtg.play,gamemode=!spectator,distance=..15] run effect give @s minecraft:glowing 3 0 false
tellraw @a[tag=mtg.play] {"text":"[量子对撞环] 切伦科夫谐振脉冲触发！中央矿核玩家显形，紫晶矿脉谐振催熟！","color":"light_purple"}
execute if score #rich1 mt.ore matches 0.. store result score #rich1 mt.ore run function mtgame:ore/choose/rich
execute if score #rich2 mt.ore matches 0.. store result score #rich2 mt.ore run function mtgame:ore/choose/rich
execute if score #rich3 mt.ore matches 0.. store result score #rich3 mt.ore run function mtgame:ore/choose/rich
execute if score #rich4 mt.ore matches 0.. store result score #rich4 mt.ore run function mtgame:ore/choose/rich
execute if score #rich5 mt.ore matches 0.. store result score #rich5 mt.ore run function mtgame:ore/choose/rich
execute if score #rich6 mt.ore matches 0.. store result score #rich6 mt.ore run function mtgame:ore/choose/rich
execute if score #rich7 mt.ore matches 0.. store result score #rich7 mt.ore run function mtgame:ore/choose/rich
execute if score #rich8 mt.ore matches 0.. store result score #rich8 mt.ore run function mtgame:ore/choose/rich
execute if score #rich9 mt.ore matches 0.. store result score #rich9 mt.ore run function mtgame:ore/choose/rich
execute if score #rich10 mt.ore matches 0.. store result score #rich10 mt.ore run function mtgame:ore/choose/rich
execute if score #rich11 mt.ore matches 0.. store result score #rich11 mt.ore run function mtgame:ore/choose/rich
execute if score #rich12 mt.ore matches 0.. store result score #rich12 mt.ore run function mtgame:ore/choose/rich
execute if score #rich13 mt.ore matches 0.. store result score #rich13 mt.ore run function mtgame:ore/choose/rich
execute if score #rich14 mt.ore matches 0.. store result score #rich14 mt.ore run function mtgame:ore/choose/rich
execute if score #rich15 mt.ore matches 0.. store result score #rich15 mt.ore run function mtgame:ore/choose/rich
execute if score #rich16 mt.ore matches 0.. store result score #rich16 mt.ore run function mtgame:ore/choose/rich
