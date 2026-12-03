execute store result score #writes mtg.match run fill 16 60 112 31 63 127 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
