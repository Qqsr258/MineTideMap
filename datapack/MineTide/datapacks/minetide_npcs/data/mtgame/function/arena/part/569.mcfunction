execute store result score #writes mtg.match run fill 117 68 113 127 71 113 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 112 68 114 127 71 127 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 20 69 8 21 69 8 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 19 69 9 21 69 9 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 25 69 9 minecraft:cobbled_deepslate run setblock 25 69 9 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 18 69 10 20 69 10 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
