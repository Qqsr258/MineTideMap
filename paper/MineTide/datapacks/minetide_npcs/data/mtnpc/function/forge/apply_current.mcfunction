data modify storage mtnpc:work item set from entity @s HandItems[0]
scoreboard players set #applied mtn.sys 0
execute if score #kind mtn.sys matches 9 store result score #applied mtn.sys run function mtnpc:forge/material_9
execute if score #kind mtn.sys matches 10 store result score #applied mtn.sys run function mtnpc:forge/material_10
execute if score #kind mtn.sys matches 11 store result score #applied mtn.sys run function mtnpc:forge/apply_enchant_11
execute if score #kind mtn.sys matches 12 store result score #applied mtn.sys run function mtnpc:forge/apply_enchant_12
execute if score #kind mtn.sys matches 13 store result score #applied mtn.sys run function mtnpc:forge/apply_enchant_13
execute if score #kind mtn.sys matches 14 store result score #applied mtn.sys run function mtnpc:forge/apply_enchant_14
execute if score #kind mtn.sys matches 15 store result score #applied mtn.sys run function mtnpc:forge/apply_enchant_15
execute if score #kind mtn.sys matches 16 store result score #applied mtn.sys run function mtnpc:forge/apply_enchant_16
execute if score #kind mtn.sys matches 18 store result score #applied mtn.sys run function mtnpc:forge/apply_enchant_18
execute unless score #applied mtn.sys matches 1 run return 0
execute if data storage mtnpc:work item.components."minecraft:custom_data".mt_repair run function mtach:journal/check_repair
execute store success score #modified mtn.sys run data modify entity @s HandItems[0] set from storage mtnpc:work item
execute unless items entity @s weapon.mainhand * run scoreboard players set #modified mtn.sys 0
