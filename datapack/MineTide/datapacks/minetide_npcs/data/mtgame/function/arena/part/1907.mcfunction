execute store result score #writes mtg.match run fill 0 100 48 15 103 63 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
