execute store result score #writes mtg.match run fill 23 100 80 31 103 95 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
