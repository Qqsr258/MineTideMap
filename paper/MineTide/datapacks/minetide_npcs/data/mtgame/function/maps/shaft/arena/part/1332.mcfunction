execute store result score #writes mtg.match run fill 1 100 32 15 103 47 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
