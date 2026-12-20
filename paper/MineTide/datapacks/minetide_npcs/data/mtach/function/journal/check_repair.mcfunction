scoreboard players set #rework mtn.sys 0
execute if data storage mtnpc:work item.components."minecraft:custom_data".mt_repair.material run function mtach:journal/check_material with storage mtnpc:work item.components."minecraft:custom_data".mt_repair
execute unless data storage mtnpc:work item.components."minecraft:custom_data".mt_repair.levels run return 0
scoreboard players set #restored mtn.sys 1
scoreboard players set #had mtn.sys 0
scoreboard players set #has mtn.sys 0
execute store result score #had mtn.sys run data get storage mtnpc:work item.components."minecraft:custom_data".mt_repair.levels."minecraft:protection"
execute store result score #has mtn.sys run data get storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:protection"
execute if score #had mtn.sys > #has mtn.sys run scoreboard players set #restored mtn.sys 0
scoreboard players set #had mtn.sys 0
scoreboard players set #has mtn.sys 0
execute store result score #had mtn.sys run data get storage mtnpc:work item.components."minecraft:custom_data".mt_repair.levels."minecraft:sharpness"
execute store result score #has mtn.sys run data get storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:sharpness"
execute if score #had mtn.sys > #has mtn.sys run scoreboard players set #restored mtn.sys 0
scoreboard players set #had mtn.sys 0
scoreboard players set #has mtn.sys 0
execute store result score #had mtn.sys run data get storage mtnpc:work item.components."minecraft:custom_data".mt_repair.levels."minecraft:efficiency"
execute store result score #has mtn.sys run data get storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:efficiency"
execute if score #had mtn.sys > #has mtn.sys run scoreboard players set #restored mtn.sys 0
scoreboard players set #had mtn.sys 0
scoreboard players set #has mtn.sys 0
execute store result score #had mtn.sys run data get storage mtnpc:work item.components."minecraft:custom_data".mt_repair.levels."minecraft:fortune"
execute store result score #has mtn.sys run data get storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:fortune"
execute if score #had mtn.sys > #has mtn.sys run scoreboard players set #restored mtn.sys 0
scoreboard players set #had mtn.sys 0
scoreboard players set #has mtn.sys 0
execute store result score #had mtn.sys run data get storage mtnpc:work item.components."minecraft:custom_data".mt_repair.levels."minecraft:quick_charge"
execute store result score #has mtn.sys run data get storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:quick_charge"
execute if score #had mtn.sys > #has mtn.sys run scoreboard players set #restored mtn.sys 0
scoreboard players set #had mtn.sys 0
scoreboard players set #has mtn.sys 0
execute store result score #had mtn.sys run data get storage mtnpc:work item.components."minecraft:custom_data".mt_repair.levels."minecraft:power"
execute store result score #has mtn.sys run data get storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:power"
execute if score #had mtn.sys > #has mtn.sys run scoreboard players set #restored mtn.sys 0
scoreboard players set #had mtn.sys 0
scoreboard players set #has mtn.sys 0
execute store result score #had mtn.sys run data get storage mtnpc:work item.components."minecraft:custom_data".mt_repair.levels."minecraft:wind_burst"
execute store result score #has mtn.sys run data get storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:wind_burst"
execute if score #had mtn.sys > #has mtn.sys run scoreboard players set #restored mtn.sys 0
execute if score #restored mtn.sys matches 1 run scoreboard players set #rework mtn.sys 1
execute if score #restored mtn.sys matches 1 run data remove storage mtnpc:work item.components."minecraft:custom_data".mt_repair.levels
