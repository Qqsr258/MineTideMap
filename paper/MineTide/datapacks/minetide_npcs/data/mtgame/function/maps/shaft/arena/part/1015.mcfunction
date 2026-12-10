execute store result score #writes mtg.match run fill 53 88 47 55 88 47 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 57 88 47 58 88 47 minecraft:blue_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 60 88 47 minecraft:air run setblock 60 88 47 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 62 88 47 minecraft:blue_ice run setblock 62 88 47 minecraft:blue_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 63 88 47 minecraft:air run setblock 63 88 47 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 48 88 32 63 91 45 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 64 88 46 72 88 46 minecraft:blue_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 73 88 46 minecraft:deepslate_iron_ore run setblock 73 88 46 minecraft:deepslate_iron_ore
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 74 88 46 minecraft:tuff run setblock 74 88 46 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
