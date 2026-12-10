execute store result score #writes mtg.match run fill 1 65 80 15 67 95 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
