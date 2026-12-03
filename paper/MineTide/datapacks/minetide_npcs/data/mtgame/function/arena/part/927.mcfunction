execute store result score #writes mtg.match run fill 64 48 0 79 51 15 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
