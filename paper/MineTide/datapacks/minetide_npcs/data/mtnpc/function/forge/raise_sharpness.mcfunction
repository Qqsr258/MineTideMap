function mtnpc:forge/next_sharpness
data modify storage mtnpc:work previous.sharpness set value 0
execute if data storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:sharpness" run data modify storage mtnpc:work previous.sharpness set from storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:sharpness"
execute store result storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:sharpness" int 1 run scoreboard players get #level mtn.sys
