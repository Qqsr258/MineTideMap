execute store result score #writes mtg.match run fill 0 32 96 15 34 111 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
