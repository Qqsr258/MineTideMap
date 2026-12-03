execute store result score #writes mtg.match run fill 80 108 80 95 111 95 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
