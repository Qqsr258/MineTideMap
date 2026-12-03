execute store result score #writes mtg.match run fill 0 108 96 15 111 111 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
