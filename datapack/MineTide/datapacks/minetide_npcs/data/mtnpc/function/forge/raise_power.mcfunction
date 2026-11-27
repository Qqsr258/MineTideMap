function mtnpc:forge/next_power
data modify storage mtnpc:work previous.power set value 0
execute if data storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:power" run data modify storage mtnpc:work previous.power set from storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:power"
execute store result storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:power" int 1 run scoreboard players get #level mtn.sys
