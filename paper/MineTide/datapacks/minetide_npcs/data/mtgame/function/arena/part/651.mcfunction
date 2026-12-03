execute store result score #writes mtg.match run fill 80 32 112 95 32 127 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 96 32 112 111 33 127 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
