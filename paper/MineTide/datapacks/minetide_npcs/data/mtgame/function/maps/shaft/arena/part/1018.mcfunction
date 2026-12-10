execute store result score #writes mtg.match run fill 93 88 47 95 89 47 minecraft:blue_ice
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 80 88 32 95 91 45 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 104 88 32 106 88 34 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 104 88 35 105 88 35 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 106 88 35 minecraft:tuff run setblock 106 88 35 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 104 88 37 106 88 38 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 104 88 39 minecraft:tuff run setblock 104 88 39 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 105 88 39 minecraft:stone run setblock 105 88 39 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
