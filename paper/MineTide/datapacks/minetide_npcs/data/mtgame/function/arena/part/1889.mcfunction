execute store result score #writes mtg.match run fill 96 100 0 111 103 15 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
