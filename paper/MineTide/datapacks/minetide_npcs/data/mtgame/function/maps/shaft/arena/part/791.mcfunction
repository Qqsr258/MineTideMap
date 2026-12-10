execute store result score #writes mtg.match run fill 48 80 32 63 83 45 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 66 80 46 70 80 46 minecraft:blue_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 79 80 46 minecraft:blue_ice run setblock 79 80 46 minecraft:blue_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 66 80 47 68 80 47 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 69 80 47 70 80 47 minecraft:blue_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 71 80 47 minecraft:tuff run setblock 71 80 47 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 72 80 46 76 80 47 minecraft:blue_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 64 80 47 64 81 47 minecraft:blue_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
