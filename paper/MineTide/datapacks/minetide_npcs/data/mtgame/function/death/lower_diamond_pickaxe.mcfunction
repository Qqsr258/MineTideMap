execute store result score #fortune mtg.match run data get storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:fortune"
execute if data storage mtgame:gear_risk item.components."minecraft:custom_data"{mtg_pick_bonus:1b} if score #fortune mtg.match matches 1 run data remove storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:fortune"
execute if data storage mtgame:gear_risk item.components."minecraft:custom_data"{mtg_pick_bonus:1b} if score #fortune mtg.match matches 2 run data modify storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:fortune" set value 1
data remove storage mtgame:gear_risk item.components."minecraft:custom_data".mtg_pick_bonus
return run data modify storage mtgame:gear_risk item.id set value "minecraft:iron_pickaxe"
