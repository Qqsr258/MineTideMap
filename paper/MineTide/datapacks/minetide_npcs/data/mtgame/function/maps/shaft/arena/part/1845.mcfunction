execute store result score #writes mtg.match run fill 32 100 80 47 103 95 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
