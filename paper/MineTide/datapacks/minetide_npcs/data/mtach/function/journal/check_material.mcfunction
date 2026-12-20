$execute if data storage mtnpc:work item{id:"minecraft:$(material)"} run scoreboard players set #rework mtn.sys 1
execute if score #rework mtn.sys matches 1 run data remove storage mtnpc:work item.components."minecraft:custom_data".mt_repair.material
