execute store result score #writes mtg.match run fill 112 72 114 127 75 127 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 47 73 12 47 73 13 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 40 73 8 47 74 8 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 48 73 7 minecraft:cobbled_deepslate run setblock 48 73 7 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 48 73 12 52 73 12 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 48 73 13 51 73 13 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 31 73 18 31 73 22 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
