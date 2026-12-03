execute store result score #writes mtg.match run fill 80 84 0 95 87 15 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
