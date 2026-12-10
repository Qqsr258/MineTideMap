execute store result score #writes mtg.match run fill 64 77 32 79 79 45 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 80 77 46 80 77 47 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 81 77 46 83 77 47 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 84 77 47 minecraft:andesite run setblock 84 77 47 minecraft:andesite
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 85 77 47 minecraft:packed_ice run setblock 85 77 47 minecraft:packed_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 86 77 47 87 77 47 minecraft:andesite
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 89 77 47 minecraft:packed_ice run setblock 89 77 47 minecraft:packed_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 90 77 46 95 77 47 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
