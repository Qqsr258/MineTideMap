execute store result score #writes mtg.match run fill 0 64 16 15 67 31 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
