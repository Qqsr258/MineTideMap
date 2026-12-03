execute store result score #writes mtg.match run fill 112 36 0 127 39 15 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
