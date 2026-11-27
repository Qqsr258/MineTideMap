function mtnpc:forge/next_punch
data modify storage mtnpc:work previous.punch set value 0
execute if data storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:punch" run data modify storage mtnpc:work previous.punch set from storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:punch"
execute store result storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:punch" int 1 run scoreboard players get #level mtn.sys
