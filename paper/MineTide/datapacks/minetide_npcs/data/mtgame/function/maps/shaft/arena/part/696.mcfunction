execute store result score #writes mtg.match run fill 1 76 112 15 79 126 minecraft:stone
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 0 76 127 15 79 127 minecraft:bedrock
scoreboard players operation #changed mtg.match += #writes mtg.match
execute store result score #writes mtg.match run fill 21 76 112 29 76 113 minecraft:tuff
scoreboard players operation #changed mtg.match += #writes mtg.match
scoreboard players add #part mtg.match 1
