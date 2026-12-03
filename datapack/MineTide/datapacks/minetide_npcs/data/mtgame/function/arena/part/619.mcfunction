execute store result score #writes mtg.match run fill 96 32 32 111 35 47 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
