execute store result score #boot_fall mtn.sys run data get storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:feather_falling"
execute if score #boot_fall mtn.sys matches 1 if data storage mtnpc:work item.components."minecraft:custom_data".mtg_boot_original_fall store result score #boot_fall mtn.sys run data get storage mtnpc:work item.components."minecraft:custom_data".mtg_boot_original_fall
data remove storage mtnpc:work item.components."minecraft:custom_data".mtg_boot_original_fall
execute if score #boot_fall mtn.sys matches ..1 run data remove storage mtnpc:work item.components."!minecraft:custom_data"
execute if score #boot_fall mtn.sys matches ..1 run data remove storage mtnpc:work item.components."!minecraft:enchantments"
execute if score #boot_fall mtn.sys matches ..1 store result storage mtnpc:work item.components."minecraft:custom_data".mtg_boot_original_fall int 1 run scoreboard players get #boot_fall mtn.sys
execute if score #boot_fall mtn.sys matches ..1 run scoreboard players set #boot_fall mtn.sys 2
execute if score #boot_fall mtn.sys matches 1.. store result storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:feather_falling" int 1 run scoreboard players get #boot_fall mtn.sys
execute if score #boot_fall mtn.sys matches 0 run data remove storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:feather_falling"
return run data modify storage mtnpc:work item.id set value "minecraft:diamond_boots"
