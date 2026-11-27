function mtnpc:forge/next_efficiency
data modify storage mtnpc:work previous.efficiency set value 0
execute if data storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:efficiency" run data modify storage mtnpc:work previous.efficiency set from storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:efficiency"
execute store result storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:efficiency" int 1 run scoreboard players get #level mtn.sys
