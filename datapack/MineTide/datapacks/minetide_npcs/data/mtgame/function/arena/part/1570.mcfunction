execute store result score #writes mtg.match run fill 112 80 16 127 83 31 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
