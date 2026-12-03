execute store result score #writes mtg.match run fill 112 60 32 127 63 47 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
