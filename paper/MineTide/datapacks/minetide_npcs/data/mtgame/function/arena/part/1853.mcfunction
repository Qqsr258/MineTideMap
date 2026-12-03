execute store result score #writes mtg.match run fill 0 96 96 15 99 111 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
