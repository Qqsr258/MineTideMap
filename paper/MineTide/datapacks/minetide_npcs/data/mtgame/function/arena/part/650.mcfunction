execute store result score #writes mtg.match run fill 64 32 112 79 35 127 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
