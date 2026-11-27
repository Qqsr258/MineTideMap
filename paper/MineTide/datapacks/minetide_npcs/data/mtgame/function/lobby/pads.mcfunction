effect give @s minecraft:resistance 2 4 true
execute if block ~ ~-1 ~ minecraft:cyan_concrete run return run function mtgame:lobby/pad/3
execute if block ~ ~-1 ~ minecraft:orange_concrete run return run function mtgame:lobby/pad/4
execute if block ~ ~-1 ~ minecraft:lime_concrete run return run function mtgame:lobby/pad/5
execute if block ~ ~-1 ~ minecraft:light_blue_concrete run return run function mtgame:lobby/pad/6
execute if block ~ ~-1 ~ minecraft:white_concrete run return run function mtgame:lobby/pad/7
scoreboard players set @s mtg.pad 0
