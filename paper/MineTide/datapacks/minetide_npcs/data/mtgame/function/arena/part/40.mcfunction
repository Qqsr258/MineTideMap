execute store result score #writes mtg.match run fill 112 32 112 127 33 127 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 0 33 26 14 33 27 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 15 33 26 15 33 27 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 0 33 28 15 33 29 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 0 33 30 13 33 30 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 15 33 30 minecraft:air run setblock 15 33 30 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 0 33 31 15 33 31 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
