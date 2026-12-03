execute store result score #writes mtg.match run fill 16 96 0 31 99 15 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
