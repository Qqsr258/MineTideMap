execute store result score #writes mtg.match run fill 16 44 115 31 47 127 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 32 44 113 33 44 113 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 32 44 114 minecraft:cobbled_deepslate run setblock 32 44 114 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 33 44 114 34 44 114 minecraft:smooth_basalt
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 35 44 114 minecraft:cobbled_deepslate run setblock 35 44 114 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 46 44 114 47 44 114 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 32 44 115 35 44 115 minecraft:smooth_basalt
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 41 44 115 47 44 115 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 33 44 116 34 44 116 minecraft:smooth_basalt
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 35 44 116 47 44 116 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 37 44 117 47 44 117 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
