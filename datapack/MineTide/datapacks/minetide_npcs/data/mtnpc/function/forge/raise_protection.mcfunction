function mtnpc:forge/next_protection
data modify storage mtnpc:work previous.protection set value 0
execute if data storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:protection" run data modify storage mtnpc:work previous.protection set from storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:protection"
execute store result storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:protection" int 1 run scoreboard players get #level mtn.sys
