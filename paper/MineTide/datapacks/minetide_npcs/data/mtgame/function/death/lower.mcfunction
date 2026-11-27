execute if items entity @s weapon.mainhand minecraft:diamond_helmet run return run data modify storage mtgame:gear_risk item.id set value "minecraft:iron_helmet"
execute if items entity @s weapon.mainhand minecraft:iron_helmet run return run data modify storage mtgame:gear_risk item.id set value "minecraft:leather_helmet"
execute if items entity @s weapon.mainhand minecraft:diamond_chestplate run return run data modify storage mtgame:gear_risk item.id set value "minecraft:iron_chestplate"
execute if items entity @s weapon.mainhand minecraft:iron_chestplate run return run data modify storage mtgame:gear_risk item.id set value "minecraft:leather_chestplate"
execute if items entity @s weapon.mainhand minecraft:diamond_leggings run return run data modify storage mtgame:gear_risk item.id set value "minecraft:iron_leggings"
execute if items entity @s weapon.mainhand minecraft:iron_leggings run return run data modify storage mtgame:gear_risk item.id set value "minecraft:leather_leggings"
execute if items entity @s weapon.mainhand minecraft:diamond_boots run return run function mtgame:death/lower_diamond_boots
execute if items entity @s weapon.mainhand minecraft:iron_boots run return run function mtgame:death/lower_iron_boots
execute if items entity @s weapon.mainhand minecraft:diamond_sword run return run function mtgame:death/lower_diamond_sword
execute if items entity @s weapon.mainhand minecraft:iron_sword run return run data modify storage mtgame:gear_risk item.id set value "minecraft:stone_sword"
execute if items entity @s weapon.mainhand minecraft:diamond_axe run return run data modify storage mtgame:gear_risk item.id set value "minecraft:iron_axe"
execute if items entity @s weapon.mainhand minecraft:iron_axe run return run data modify storage mtgame:gear_risk item.id set value "minecraft:stone_axe"
execute if items entity @s weapon.mainhand minecraft:diamond_pickaxe run return run function mtgame:death/lower_diamond_pickaxe
execute if items entity @s weapon.mainhand minecraft:iron_pickaxe unless data storage mtgame:gear_risk item.components."minecraft:custom_data"{mtg_starter_pick:1b} run return run data modify storage mtgame:gear_risk item.id set value "minecraft:stone_pickaxe"
execute if items entity @s weapon.mainhand minecraft:diamond_shovel run return run data modify storage mtgame:gear_risk item.id set value "minecraft:iron_shovel"
execute if items entity @s weapon.mainhand minecraft:iron_shovel run return run data modify storage mtgame:gear_risk item.id set value "minecraft:stone_shovel"
execute if items entity @s weapon.mainhand minecraft:diamond_hoe run return run data modify storage mtgame:gear_risk item.id set value "minecraft:iron_hoe"
execute if items entity @s weapon.mainhand minecraft:iron_hoe run return run data modify storage mtgame:gear_risk item.id set value "minecraft:stone_hoe"
execute unless data storage mtgame:gear_risk item.components."minecraft:custom_data".minetide_forge_uses run return 0
execute store result score #uses mtg.match run data get storage mtgame:gear_risk item.components."minecraft:custom_data".minetide_forge_uses
scoreboard players set #lost_uses mtg.match 0
execute if data storage mtgame:gear_risk item.components."minecraft:custom_data".mtg_lost_enchants store result score #lost_uses mtg.match run data get storage mtgame:gear_risk item.components."minecraft:custom_data".mtg_lost_enchants
execute unless score #uses mtg.match > #lost_uses mtg.match run return 0
execute if data storage mtgame:gear_risk item.components."minecraft:custom_data".mtg_enchant_history[-1] run return run function mtgame:death/restore_enchant
execute if items entity @s weapon.mainhand #mtnpc:armor run return run function mtgame:death/legacy_11
execute if items entity @s weapon.mainhand #mtnpc:smith_melee run return run function mtgame:death/legacy_12
execute if items entity @s weapon.mainhand #minecraft:pickaxes run return run function mtgame:death/legacy_13
execute if items entity @s weapon.mainhand minecraft:bow run return run function mtgame:death/legacy_14
execute if items entity @s weapon.mainhand minecraft:diamond_pickaxe run return run function mtgame:death/legacy_15
execute if items entity @s weapon.mainhand minecraft:diamond_pickaxe run return run function mtgame:death/legacy_16
return 0
