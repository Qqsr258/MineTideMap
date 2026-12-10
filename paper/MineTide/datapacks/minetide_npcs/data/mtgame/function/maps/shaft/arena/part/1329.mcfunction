execute store result score #writes mtg.match run fill 96 100 16 103 103 31 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 108 100 16 111 103 31 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
