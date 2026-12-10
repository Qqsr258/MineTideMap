execute store result score #writes mtg.match run fill 64 80 32 79 83 45 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 91 80 46 92 80 46 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 86 80 47 minecraft:andesite run setblock 86 80 47 minecraft:andesite
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 87 80 47 minecraft:clay run setblock 87 80 47 minecraft:clay
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 88 80 47 minecraft:packed_ice run setblock 88 80 47 minecraft:packed_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 89 80 47 minecraft:cracked_stone_bricks run setblock 89 80 47 minecraft:cracked_stone_bricks
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 83 80 46 83 81 46 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 90 80 46 90 81 46 minecraft:blue_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 94 80 46 94 81 46 minecraft:blue_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
