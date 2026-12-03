execute store result score #writes mtg.match run fill 80 64 16 95 67 31 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
