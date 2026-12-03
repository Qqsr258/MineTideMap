execute store result score #writes mtg.match run fill 80 104 0 95 107 15 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
