execute store result score #writes mtg.match run fill 32 108 32 47 110 45 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 32 108 46 47 110 47 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
