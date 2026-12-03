execute store result score #writes mtg.match run fill 48 32 80 63 32 95 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 64 32 80 79 33 95 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
