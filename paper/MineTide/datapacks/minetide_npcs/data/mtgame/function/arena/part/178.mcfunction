execute store result score #writes mtg.match run fill 117 40 113 127 43 113 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 112 40 114 127 43 127 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 44 41 10 minecraft:smooth_basalt run setblock 44 41 10 minecraft:smooth_basalt
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 44 41 11 47 41 11 minecraft:smooth_basalt
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 45 41 12 47 41 12 minecraft:smooth_basalt
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 46 41 13 47 41 13 minecraft:smooth_basalt
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
