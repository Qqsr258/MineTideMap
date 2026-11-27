execute store result score #fortune mtn.sys run data get storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:fortune"
execute unless data storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:silk_touch" if score #fortune mtn.sys matches 0..1 run function mtnpc:forge/pick_bonus
return run data modify storage mtnpc:work item.id set value "minecraft:diamond_pickaxe"
