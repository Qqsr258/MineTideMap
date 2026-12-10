execute store result score #writes mtg.match run fill 24 104 32 31 107 45 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 16 104 32 22 107 47 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
