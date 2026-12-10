execute store result score #writes mtg.match run fill 127 76 64 127 79 79 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 0 76 80 0 79 95 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
