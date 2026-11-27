execute store result score #writes mtg.match run fill 114 39 112 118 39 112 minecraft:smooth_basalt
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 112 39 113 minecraft:cobbled_deepslate run setblock 112 39 113 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 113 39 113 116 39 113 minecraft:smooth_basalt
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
