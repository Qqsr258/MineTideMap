execute store result score #writes mtg.match run fill 112 76 0 127 79 15 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
