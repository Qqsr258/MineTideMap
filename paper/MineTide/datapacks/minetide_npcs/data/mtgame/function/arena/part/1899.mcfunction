execute store result score #writes mtg.match run fill 0 100 32 15 103 47 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
