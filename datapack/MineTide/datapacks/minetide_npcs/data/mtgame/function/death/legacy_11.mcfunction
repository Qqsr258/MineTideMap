scoreboard players set #lvl mtg.match 0
execute if data storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:protection" store result score #lvl mtg.match run data get storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:protection"
scoreboard players remove #lvl mtg.match 1
execute if score #lvl mtg.match matches 1.. store result storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:protection" int 1 run scoreboard players get #lvl mtg.match
execute if score #lvl mtg.match matches ..0 run data remove storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:protection"
return run function mtgame:death/use_lost
