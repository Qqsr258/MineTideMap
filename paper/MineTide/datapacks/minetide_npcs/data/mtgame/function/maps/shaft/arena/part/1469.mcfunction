execute store result score #writes mtg.match run fill 32 108 112 47 110 126 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 32 108 127 47 110 127 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
