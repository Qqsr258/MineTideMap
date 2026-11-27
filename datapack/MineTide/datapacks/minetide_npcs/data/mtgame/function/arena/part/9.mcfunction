execute store result score #writes mtg.match run fill 48 32 16 63 32 27 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 55 32 28 63 32 28 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 48 32 28 52 32 29 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 55 32 29 minecraft:cobbled_deepslate run setblock 55 32 29 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 56 32 29 63 32 29 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 48 32 30 53 32 30 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 55 32 30 56 32 30 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 57 32 30 63 32 30 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 48 32 31 63 32 31 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
