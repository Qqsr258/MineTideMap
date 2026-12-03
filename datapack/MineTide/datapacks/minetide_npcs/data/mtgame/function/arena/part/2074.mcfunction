execute store result score #writes mtg.match run fill 0 108 112 15 111 127 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
