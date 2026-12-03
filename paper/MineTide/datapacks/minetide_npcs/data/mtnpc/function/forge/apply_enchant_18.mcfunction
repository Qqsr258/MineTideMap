data remove storage mtnpc:work item.components."!minecraft:enchantments"
data modify storage mtnpc:work previous set value {}
scoreboard players set #level mtn.sys 0
execute if data storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:wind_burst" store result score #level mtn.sys run data get storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:wind_burst"
execute if score #level mtn.sys matches ..0 run function mtnpc:forge/raise_wind_burst
data remove storage mtnpc:work item.components."!minecraft:custom_data"
data modify storage mtnpc:work item.components."minecraft:custom_data".mtg_enchant_history append from storage mtnpc:work previous
scoreboard players set #uses mtn.sys 0
execute if data storage mtnpc:work item.components."minecraft:custom_data".minetide_forge_uses store result score #uses mtn.sys run data get storage mtnpc:work item.components."minecraft:custom_data".minetide_forge_uses
scoreboard players add #uses mtn.sys 1
execute store result storage mtnpc:work item.components."minecraft:custom_data".minetide_forge_uses int 1 run scoreboard players get #uses mtn.sys
return 1
