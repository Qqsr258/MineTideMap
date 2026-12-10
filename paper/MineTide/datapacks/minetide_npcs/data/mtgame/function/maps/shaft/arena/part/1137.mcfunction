execute store result score #writes mtg.match run fill 1 92 32 15 95 47 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 23 92 32 minecraft:tuff run setblock 23 92 32 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 21 92 33 21 92 37 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 21 92 38 22 92 40 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
