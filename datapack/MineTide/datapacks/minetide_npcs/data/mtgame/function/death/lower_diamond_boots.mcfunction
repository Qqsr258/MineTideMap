execute store result score #boot_fall mtn.sys run data get storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:feather_falling"
execute if score #boot_fall mtn.sys matches 2 if data storage mtgame:gear_risk item.components."minecraft:custom_data".mtg_boot_original_fall store result score #boot_fall mtn.sys run data get storage mtgame:gear_risk item.components."minecraft:custom_data".mtg_boot_original_fall
data remove storage mtgame:gear_risk item.components."minecraft:custom_data".mtg_boot_original_fall
execute if score #boot_fall mtn.sys matches ..0 run data remove storage mtgame:gear_risk item.components."!minecraft:custom_data"
execute if score #boot_fall mtn.sys matches ..0 run data remove storage mtgame:gear_risk item.components."!minecraft:enchantments"
execute if score #boot_fall mtn.sys matches ..0 store result storage mtgame:gear_risk item.components."minecraft:custom_data".mtg_boot_original_fall int 1 run scoreboard players get #boot_fall mtn.sys
execute if score #boot_fall mtn.sys matches ..0 run scoreboard players set #boot_fall mtn.sys 1
execute if score #boot_fall mtn.sys matches 1.. store result storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:feather_falling" int 1 run scoreboard players get #boot_fall mtn.sys
execute if score #boot_fall mtn.sys matches 0 run data remove storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:feather_falling"
return run data modify storage mtgame:gear_risk item.id set value "minecraft:iron_boots"
