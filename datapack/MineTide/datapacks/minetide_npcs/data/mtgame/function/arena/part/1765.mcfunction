execute store result score #writes mtg.match run fill 112 92 0 127 95 15 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
