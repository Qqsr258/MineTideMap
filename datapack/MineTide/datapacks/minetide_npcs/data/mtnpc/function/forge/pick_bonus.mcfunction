data remove storage mtnpc:work item.components."!minecraft:custom_data"
data remove storage mtnpc:work item.components."!minecraft:enchantments"
data modify storage mtnpc:work item.components."minecraft:custom_data".mtg_pick_bonus set value 1b
scoreboard players add #fortune mtn.sys 1
execute store result storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:fortune" int 1 run scoreboard players get #fortune mtn.sys
