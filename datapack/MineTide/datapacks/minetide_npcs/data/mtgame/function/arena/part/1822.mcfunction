execute store result score #writes mtg.match run fill 48 96 0 63 99 15 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
