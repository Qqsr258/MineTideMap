execute store result score #writes mtg.match run fill 96 108 0 111 111 15 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
