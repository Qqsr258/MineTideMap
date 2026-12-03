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
return 0
