execute store result score #writes mtg.match run fill 48 60 42 54 60 46 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 49 60 47 54 60 47 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run execute unless block 77 60 38 minecraft:cobbled_deepslate run setblock 77 60 38 minecraft:cobbled_deepslate
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 78 60 32 79 63 38 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 77 60 39 79 63 40 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 76 60 41 79 63 41 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 75 60 42 79 63 45 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 76 60 46 79 63 47 minecraft:air
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
