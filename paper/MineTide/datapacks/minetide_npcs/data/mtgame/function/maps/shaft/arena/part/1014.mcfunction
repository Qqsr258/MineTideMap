execute store result score #writes mtg.match run fill 32 88 32 47 91 45 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 49 88 46 minecraft:yellow_wool run setblock 49 88 46 minecraft:yellow_wool
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 50 88 46 minecraft:blue_ice run setblock 50 88 46 minecraft:blue_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 54 88 46 58 88 46 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 59 88 46 60 88 46 minecraft:blue_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 62 88 46 minecraft:tuff run setblock 62 88 46 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 63 88 46 minecraft:blue_ice run setblock 63 88 46 minecraft:blue_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 48 88 47 minecraft:air run setblock 48 88 47 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 50 88 47 minecraft:air run setblock 50 88 47 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
