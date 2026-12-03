execute store result score #writes mtg.match run fill 112 32 32 127 35 47 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
