execute store result score #writes mtg.match run fill 80 100 0 95 103 15 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
