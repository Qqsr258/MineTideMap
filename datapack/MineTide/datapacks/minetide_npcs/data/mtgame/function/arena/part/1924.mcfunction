execute store result score #writes mtg.match run fill 0 100 96 15 103 111 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
