execute store result score #writes mtg.match run fill 16 48 115 31 51 127 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 32 48 112 36 48 112 minecraft:smooth_basalt
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 37 48 112 47 48 112 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 38 48 113 47 48 113 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 35 48 113 36 48 114 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 38 48 114 minecraft:cobbled_deepslate run setblock 38 48 114 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 32 48 113 34 48 115 minecraft:smooth_basalt
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 35 48 115 38 48 115 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 33 48 116 34 48 116 minecraft:smooth_basalt
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 35 48 116 37 48 116 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 37 48 117 minecraft:cobbled_deepslate run setblock 37 48 117 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
