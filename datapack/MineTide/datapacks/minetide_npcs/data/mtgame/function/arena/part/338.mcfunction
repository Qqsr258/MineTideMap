execute store result score #writes mtg.match run fill 112 52 114 127 55 127 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 31 53 5 31 53 10 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 34 53 7 40 53 7 minecraft:smooth_basalt
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 41 53 7 43 53 7 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 34 53 8 42 53 8 minecraft:smooth_basalt
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 43 53 8 minecraft:cobbled_deepslate run setblock 43 53 8 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 34 53 9 41 53 9 minecraft:smooth_basalt
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
