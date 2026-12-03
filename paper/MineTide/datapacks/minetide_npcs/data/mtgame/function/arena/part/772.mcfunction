execute store result score #writes mtg.match run fill 80 40 16 95 43 31 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
