execute store result score #writes mtg.match run fill 112 60 16 127 63 31 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
