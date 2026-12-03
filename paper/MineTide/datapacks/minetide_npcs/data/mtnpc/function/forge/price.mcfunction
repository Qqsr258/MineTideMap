execute if score @s mtn.kind matches 14 run return run scoreboard players set @s mtn.price 1
execute if score @s mtn.kind matches 17 run return run scoreboard players set @s mtn.price 2
$execute if data storage mtnpc:orders entries.p$(id){id:"minecraft:diamond_pickaxe"} run return run scoreboard players set @s mtn.price 1
$execute store result score @s mtn.price run data get storage mtnpc:orders entries.p$(id).components."minecraft:custom_data".minetide_forge_uses
scoreboard players add @s mtn.price 1
