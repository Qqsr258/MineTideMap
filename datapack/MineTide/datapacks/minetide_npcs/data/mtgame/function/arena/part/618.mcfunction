execute store result score #writes mtg.match run fill 80 32 32 95 35 47 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
