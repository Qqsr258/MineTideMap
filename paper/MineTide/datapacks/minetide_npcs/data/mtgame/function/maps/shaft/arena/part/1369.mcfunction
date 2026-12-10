execute store result score #writes mtg.match run fill 96 104 1 111 107 7 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 96 104 15 103 107 15 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 108 104 8 111 107 15 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 112 104 0 127 107 0 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
