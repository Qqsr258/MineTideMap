execute store result score #writes mtg.match run fill 16 32 80 31 32 95 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
