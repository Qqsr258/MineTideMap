execute store result score #writes mtg.match run fill 62 84 46 63 84 46 minecraft:blue_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 48 84 47 51 84 47 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 52 84 47 minecraft:blue_ice run setblock 52 84 47 minecraft:blue_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 53 84 47 minecraft:tuff run setblock 53 84 47 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 55 84 47 minecraft:blue_ice run setblock 55 84 47 minecraft:blue_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 58 84 47 60 84 47 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 62 84 47 63 84 47 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 48 84 32 63 87 45 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 65 84 46 68 84 46 minecraft:blue_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
