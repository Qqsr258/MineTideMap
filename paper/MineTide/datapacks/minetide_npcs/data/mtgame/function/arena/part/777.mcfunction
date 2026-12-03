execute store result score #writes mtg.match run fill 80 40 32 95 43 47 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
