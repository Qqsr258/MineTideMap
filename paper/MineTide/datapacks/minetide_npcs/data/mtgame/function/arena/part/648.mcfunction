execute store result score #writes mtg.match run fill 32 32 112 47 33 127 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
