execute store result score #writes mtg.match run fill 1 96 80 15 98 95 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 0 96 80 0 99 95 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 21 96 80 30 96 80 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 31 96 80 minecraft:stone run setblock 31 96 80 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 23 96 81 31 96 81 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 23 96 85 26 96 85 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 23 96 86 27 96 86 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 23 96 87 26 96 88 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 22 96 89 27 96 89 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 30 96 85 31 96 90 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 21 96 91 25 96 91 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 28 96 91 31 96 92 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 21 96 92 23 96 93 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
