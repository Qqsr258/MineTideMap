execute store result score #writes mtg.match run fill 80 32 80 95 35 95 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
