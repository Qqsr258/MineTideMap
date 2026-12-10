execute store result score #writes mtg.match run fill 112 108 112 126 110 126 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 127 108 112 127 110 126 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 112 108 127 127 110 127 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
