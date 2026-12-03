execute store result score #writes mtg.match run fill 64 32 0 79 35 15 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
