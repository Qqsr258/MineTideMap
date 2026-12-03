execute store result score #writes mtg.match run fill 16 100 48 31 103 63 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
