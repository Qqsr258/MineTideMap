execute store result score #writes mtg.match run fill 0 100 16 0 103 31 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
