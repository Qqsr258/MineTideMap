execute store result score #writes mtg.match run fill 0 40 0 15 43 15 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
