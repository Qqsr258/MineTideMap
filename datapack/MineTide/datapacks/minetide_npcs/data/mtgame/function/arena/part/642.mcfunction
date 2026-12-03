execute store result score #writes mtg.match run fill 48 32 105 63 32 111 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
