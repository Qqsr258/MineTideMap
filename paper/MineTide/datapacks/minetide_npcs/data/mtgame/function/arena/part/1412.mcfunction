execute store result score #writes mtg.match run fill 0 72 16 15 75 31 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
