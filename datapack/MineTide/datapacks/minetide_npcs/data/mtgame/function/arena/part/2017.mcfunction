execute store result score #writes mtg.match run fill 32 107 80 47 107 95 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
