execute store result score #writes mtg.match run fill 48 32 112 63 33 127 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
