execute store result score #writes mtg.match run fill 112 100 16 127 103 31 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
