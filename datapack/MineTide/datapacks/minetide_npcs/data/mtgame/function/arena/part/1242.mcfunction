execute store result score #writes mtg.match run fill 0 64 0 15 67 15 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
