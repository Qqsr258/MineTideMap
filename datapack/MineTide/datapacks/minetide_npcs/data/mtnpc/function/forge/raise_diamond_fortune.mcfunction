function mtnpc:forge/next_diamond_fortune
data modify storage mtnpc:work previous.fortune set value 0
execute if data storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:fortune" run data modify storage mtnpc:work previous.fortune set from storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:fortune"
execute if data storage mtnpc:work item.components."minecraft:custom_data"{mtg_pick_bonus:1b} if data storage mtnpc:work previous{fortune:1} run data modify storage mtnpc:work previous.fortune set value 0
execute store result storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:fortune" int 1 run scoreboard players get #level mtn.sys
