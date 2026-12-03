execute store result score #writes mtg.match run fill 32 32 48 47 32 63 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
