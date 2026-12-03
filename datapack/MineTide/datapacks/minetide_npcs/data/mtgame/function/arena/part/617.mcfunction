execute store result score #writes mtg.match run fill 64 32 32 79 34 47 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
