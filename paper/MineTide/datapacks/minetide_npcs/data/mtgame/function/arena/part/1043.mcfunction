execute store result score #writes mtg.match run fill 112 52 112 127 55 127 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
