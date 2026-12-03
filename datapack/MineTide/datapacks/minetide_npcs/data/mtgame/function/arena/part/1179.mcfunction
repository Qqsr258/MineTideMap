execute store result score #writes mtg.match run fill 80 60 32 95 63 47 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
