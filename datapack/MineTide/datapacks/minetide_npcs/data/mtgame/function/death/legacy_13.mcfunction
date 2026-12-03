scoreboard players set #lvl mtg.match 0
execute if data storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:efficiency" store result score #lvl mtg.match run data get storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:efficiency"
scoreboard players remove #lvl mtg.match 2
execute if score #lvl mtg.match matches 1.. store result storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:efficiency" int 1 run scoreboard players get #lvl mtg.match
execute if score #lvl mtg.match matches ..0 run data remove storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:efficiency"
scoreboard players set #lvl mtg.match 0
execute if data storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:fortune" store result score #lvl mtg.match run data get storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:fortune"
scoreboard players remove #lvl mtg.match 1
execute if score #lvl mtg.match matches 1.. store result storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:fortune" int 1 run scoreboard players get #lvl mtg.match
execute if score #lvl mtg.match matches ..0 run data remove storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:fortune"
execute if data storage mtgame:gear_risk item.components."minecraft:custom_data"{mtg_pick_bonus:1b} unless data storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:fortune" run data modify storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:fortune" set value 1
return run function mtgame:death/use_lost
