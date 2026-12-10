execute store result score #writes mtg.match run fill 24 80 32 31 83 45 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 25 80 46 31 83 47 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 38 80 46 minecraft:cracked_stone_bricks run setblock 38 80 46 minecraft:cracked_stone_bricks
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 40 80 46 minecraft:andesite run setblock 40 80 46 minecraft:andesite
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 41 80 46 minecraft:clay run setblock 41 80 46 minecraft:clay
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 42 80 46 minecraft:packed_ice run setblock 42 80 46 minecraft:packed_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 43 80 46 minecraft:cracked_stone_bricks run setblock 43 80 46 minecraft:cracked_stone_bricks
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 44 80 46 46 80 46 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 47 80 46 minecraft:blue_ice run setblock 47 80 46 minecraft:blue_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 38 80 47 minecraft:air run setblock 38 80 47 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 40 80 47 41 80 47 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 43 80 47 45 80 47 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 47 80 47 47 81 47 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
