execute store result score #writes mtg.match run fill 112 80 16 126 80 31 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 127 80 16 127 83 31 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 1 80 32 15 80 47 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 0 80 32 0 83 47 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 21 80 32 23 80 33 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 21 80 34 22 80 34 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 23 80 34 minecraft:stone run setblock 23 80 34 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 21 80 35 23 80 41 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 23 80 42 minecraft:blue_ice run setblock 23 80 42 minecraft:blue_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 16 80 32 20 80 47 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 21 80 47 23 80 47 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 21 80 42 22 81 45 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 21 80 46 24 82 46 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
