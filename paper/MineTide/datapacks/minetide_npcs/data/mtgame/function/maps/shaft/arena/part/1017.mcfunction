execute store result score #writes mtg.match run fill 64 88 32 79 91 45 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 84 88 46 86 88 46 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 88 88 46 93 88 46 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 95 88 46 minecraft:tuff run setblock 95 88 46 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 80 88 47 minecraft:air run setblock 80 88 47 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 82 88 47 minecraft:tuff run setblock 82 88 47 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 83 88 46 83 88 47 minecraft:blue_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 84 88 47 minecraft:tuff run setblock 84 88 47 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 85 88 47 87 88 47 minecraft:blue_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
