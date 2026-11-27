execute store result score #writes mtg.match run fill 0 60 0 15 63 15 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
