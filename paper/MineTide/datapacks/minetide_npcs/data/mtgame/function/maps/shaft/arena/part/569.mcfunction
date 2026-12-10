execute store result score #writes mtg.match run fill 112 72 112 126 74 126 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 127 72 112 127 75 126 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 112 72 127 127 75 127 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 22 73 5 31 73 7 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 22 73 9 25 73 9 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 30 73 9 minecraft:tuff run setblock 30 73 9 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 21 73 10 24 73 10 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 27 73 10 minecraft:stone run setblock 27 73 10 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 21 73 11 25 73 11 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 28 73 12 29 73 12 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 21 73 13 28 73 13 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 29 73 13 minecraft:stone run setblock 29 73 13 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
