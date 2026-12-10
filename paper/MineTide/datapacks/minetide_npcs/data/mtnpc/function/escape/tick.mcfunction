execute as @e[type=minecraft:potion,tag=!mtn.escape_seen] if data entity @s Item.components."minecraft:custom_data"{mt_escape:1b} run function mtnpc:escape/launch
execute as @e[type=minecraft:area_effect_cloud] if data entity @s potion_contents{custom_color:7952296,custom_effects:[{id:"minecraft:luck"}]} at @s run function mtnpc:escape/impact
execute as @e[type=minecraft:area_effect_cloud] if data entity @s potion_contents{custom_color:7952297,custom_effects:[{id:"minecraft:luck"}]} at @s run function mtnpc:escape/from_north
execute as @e[type=minecraft:area_effect_cloud] if data entity @s potion_contents{custom_color:7952298,custom_effects:[{id:"minecraft:luck"}]} at @s run function mtnpc:escape/from_east
