function mtnpc:forge/next_wind_burst
data modify storage mtnpc:work previous.wind_burst set value 0
execute if data storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:wind_burst" run data modify storage mtnpc:work previous.wind_burst set from storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:wind_burst"
execute store result storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:wind_burst" int 1 run scoreboard players get #level mtn.sys
