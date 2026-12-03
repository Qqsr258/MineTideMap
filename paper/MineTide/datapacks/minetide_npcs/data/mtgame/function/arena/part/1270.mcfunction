execute store result score #writes mtg.match run fill 80 64 64 95 67 79 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
