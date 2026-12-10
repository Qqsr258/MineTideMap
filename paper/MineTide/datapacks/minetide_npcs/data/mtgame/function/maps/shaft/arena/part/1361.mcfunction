execute store result score #writes mtg.match run fill 112 100 112 126 103 126 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 127 100 112 127 103 126 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
