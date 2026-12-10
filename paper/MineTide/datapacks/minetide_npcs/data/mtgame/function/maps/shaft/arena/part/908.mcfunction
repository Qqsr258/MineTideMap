execute store result score #writes mtg.match run fill 32 84 32 47 87 45 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 32 84 46 37 87 47 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 48 84 46 54 84 46 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 56 84 46 minecraft:tuff run setblock 56 84 46 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 57 84 46 60 84 46 minecraft:blue_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
