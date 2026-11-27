execute store result score #sweep mtn.sys run data get storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:sweeping_edge"
execute if score #sweep mtn.sys matches ..1 run data remove storage mtnpc:work item.components."!minecraft:custom_data"
execute if score #sweep mtn.sys matches ..1 run data remove storage mtnpc:work item.components."!minecraft:enchantments"
execute if score #sweep mtn.sys matches ..1 store result storage mtnpc:work item.components."minecraft:custom_data".mtg_sweep_before int 1 run scoreboard players get #sweep mtn.sys
execute if score #sweep mtn.sys matches ..1 run data modify storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:sweeping_edge" set value 2
return run data modify storage mtnpc:work item.id set value "minecraft:diamond_sword"
