execute store result score #writes mtg.match run fill 112 100 48 127 103 63 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
