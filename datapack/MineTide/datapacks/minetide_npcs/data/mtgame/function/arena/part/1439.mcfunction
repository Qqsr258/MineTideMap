execute store result score #writes mtg.match run fill 0 72 112 15 75 127 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
