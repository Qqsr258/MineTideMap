execute store result score #writes mtg.match run fill 16 96 16 31 99 31 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
