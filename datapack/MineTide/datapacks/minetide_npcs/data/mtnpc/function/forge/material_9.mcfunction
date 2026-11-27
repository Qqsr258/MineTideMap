execute if data storage mtnpc:work item.components."minecraft:custom_data"{mtg_starter_pick:1b} run data remove storage mtnpc:work item.components."minecraft:tool"
execute if items entity @s weapon.mainhand minecraft:leather_helmet run return run data modify storage mtnpc:work item.id set value "minecraft:iron_helmet"
execute if items entity @s weapon.mainhand minecraft:leather_chestplate run return run data modify storage mtnpc:work item.id set value "minecraft:iron_chestplate"
execute if items entity @s weapon.mainhand minecraft:leather_leggings run return run data modify storage mtnpc:work item.id set value "minecraft:iron_leggings"
execute if items entity @s weapon.mainhand minecraft:leather_boots run return run function mtnpc:forge/upgrade_leather_boots
execute if items entity @s weapon.mainhand minecraft:stone_sword run return run data modify storage mtnpc:work item.id set value "minecraft:iron_sword"
execute if items entity @s weapon.mainhand minecraft:stone_axe run return run data modify storage mtnpc:work item.id set value "minecraft:iron_axe"
execute if items entity @s weapon.mainhand minecraft:stone_pickaxe run return run data modify storage mtnpc:work item.id set value "minecraft:iron_pickaxe"
execute if items entity @s weapon.mainhand minecraft:stone_shovel run return run data modify storage mtnpc:work item.id set value "minecraft:iron_shovel"
execute if items entity @s weapon.mainhand minecraft:stone_hoe run return run data modify storage mtnpc:work item.id set value "minecraft:iron_hoe"
return 0
