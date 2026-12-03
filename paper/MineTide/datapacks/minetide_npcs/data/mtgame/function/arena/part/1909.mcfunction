execute store result score #writes mtg.match run fill 42 100 48 47 100 48 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 32 100 49 minecraft:deepslate[axis=y] run setblock 32 100 49 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 41 100 49 47 100 49 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 40 100 50 47 100 50 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 32 100 50 35 100 51 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 39 100 51 47 100 51 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 32 100 52 47 100 63 minecraft:deepslate[axis=y]
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
