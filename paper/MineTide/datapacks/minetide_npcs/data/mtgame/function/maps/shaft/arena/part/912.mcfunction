execute store result score #writes mtg.match run fill 80 84 32 95 87 45 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 104 84 32 106 84 33 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 104 84 34 104 84 35 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 105 84 34 106 84 35 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 104 84 36 106 84 38 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 104 84 39 minecraft:tuff run setblock 104 84 39 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 104 84 43 104 84 44 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 105 84 42 106 84 44 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
