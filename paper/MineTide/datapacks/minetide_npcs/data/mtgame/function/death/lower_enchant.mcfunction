execute unless data storage mtgame:gear_risk item.components."minecraft:custom_data".minetide_forge_uses run return 0
execute store result score #uses mtg.match run data get storage mtgame:gear_risk item.components."minecraft:custom_data".minetide_forge_uses
scoreboard players set #lost_uses mtg.match 0
execute if data storage mtgame:gear_risk item.components."minecraft:custom_data".mtg_lost_enchants store result score #lost_uses mtg.match run data get storage mtgame:gear_risk item.components."minecraft:custom_data".mtg_lost_enchants
execute unless score #uses mtg.match > #lost_uses mtg.match run return 0
execute if data storage mtgame:gear_risk item.components."minecraft:custom_data".mtg_enchant_history[-1] run return run function mtgame:death/restore_enchant
execute if items entity @s weapon.mainhand minecraft:mace if data storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:sharpness" run return run function mtgame:death/legacy_12
execute if items entity @s weapon.mainhand minecraft:mace unless data storage mtgame:gear_risk item.components."minecraft:enchantments".levels."minecraft:wind_burst" run return 0
execute if items entity @s weapon.mainhand #mtnpc:armor run return run function mtgame:death/legacy_11
execute if items entity @s weapon.mainhand #mtnpc:smith_melee run return run function mtgame:death/legacy_12
execute if items entity @s weapon.mainhand #minecraft:pickaxes run return run function mtgame:death/legacy_13
execute if items entity @s weapon.mainhand minecraft:crossbow run return run function mtgame:death/legacy_14
execute if items entity @s weapon.mainhand minecraft:diamond_pickaxe run return run function mtgame:death/legacy_15
execute if items entity @s weapon.mainhand minecraft:diamond_pickaxe run return run function mtgame:death/legacy_16
execute if items entity @s weapon.mainhand minecraft:mace run return run function mtgame:death/legacy_18
return 0
