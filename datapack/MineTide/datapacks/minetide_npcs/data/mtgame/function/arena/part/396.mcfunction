execute store result score #writes mtg.match run fill 112 56 114 127 59 127 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 29 57 7 minecraft:cobbled_deepslate run setblock 29 57 7 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 26 57 8 29 57 8 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 20 57 9 29 57 9 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 21 57 10 minecraft:cobbled_deepslate run setblock 21 57 10 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 24 57 10 29 57 10 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 25 57 11 29 57 11 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
