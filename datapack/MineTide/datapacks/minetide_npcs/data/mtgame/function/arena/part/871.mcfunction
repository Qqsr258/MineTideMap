execute store result score #writes mtg.match run fill 112 44 64 127 46 79 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 13 44 80 15 44 86 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 12 44 87 15 44 91 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 11 44 94 minecraft:deepslate[axis=y] run setblock 11 44 94 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 13 44 92 15 44 94 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
