execute store result score #writes mtg.match run fill 16 100 96 22 103 111 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 108 100 96 111 103 111 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
