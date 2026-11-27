scoreboard players set #lvl mtg.match 0
execute if data storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:power" store result score #lvl mtg.match run data get storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:power"
scoreboard players remove #lvl mtg.match 1
execute if score #lvl mtg.match matches 1.. store result storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:power" int 1 run scoreboard players get #lvl mtg.match
execute if score #lvl mtg.match matches ..0 run data remove storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:power"
scoreboard players set #lvl mtg.match 0
execute if data storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:punch" store result score #lvl mtg.match run data get storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:punch"
scoreboard players remove #lvl mtg.match 1
execute if score #lvl mtg.match matches 1.. store result storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:punch" int 1 run scoreboard players get #lvl mtg.match
execute if score #lvl mtg.match matches ..0 run data remove storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:punch"
return run function mtgame:death/use_lost
