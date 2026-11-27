execute if items entity @s weapon.mainhand minecraft:iron_helmet run return run data modify storage mtnpc:work item.id set value "minecraft:diamond_helmet"
execute if items entity @s weapon.mainhand minecraft:iron_chestplate run return run data modify storage mtnpc:work item.id set value "minecraft:diamond_chestplate"
execute if items entity @s weapon.mainhand minecraft:iron_leggings run return run data modify storage mtnpc:work item.id set value "minecraft:diamond_leggings"
execute if items entity @s weapon.mainhand minecraft:iron_boots run return run function mtnpc:forge/upgrade_iron_boots
execute if items entity @s weapon.mainhand minecraft:iron_sword run return run function mtnpc:forge/upgrade_iron_sword
execute if items entity @s weapon.mainhand minecraft:iron_axe run return run data modify storage mtnpc:work item.id set value "minecraft:diamond_axe"
execute if items entity @s weapon.mainhand minecraft:iron_pickaxe run return run function mtnpc:forge/upgrade_iron_pickaxe
execute if items entity @s weapon.mainhand minecraft:iron_shovel run return run data modify storage mtnpc:work item.id set value "minecraft:diamond_shovel"
execute if items entity @s weapon.mainhand minecraft:iron_hoe run return run data modify storage mtnpc:work item.id set value "minecraft:diamond_hoe"
return 0
