function mtnpc:forge/next_quick_charge
data modify storage mtnpc:work previous.quick_charge set value 1
execute if data storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:quick_charge" run data modify storage mtnpc:work previous.quick_charge set from storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:quick_charge"
execute store result storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:quick_charge" int 1 run scoreboard players get #level mtn.sys
