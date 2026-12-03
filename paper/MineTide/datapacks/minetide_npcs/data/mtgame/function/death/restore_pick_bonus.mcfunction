execute store result score #fortune mtg.match run data get storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:fortune"
scoreboard players add #fortune mtg.match 1
execute store result storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:fortune" int 1 run scoreboard players get #fortune mtg.match
