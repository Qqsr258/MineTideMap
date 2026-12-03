scoreboard players set @s mtn.price 0
$data modify storage mtnpc:forge_tx item set from storage mtnpc:orders entries.p$(id)
execute unless function mtnpc:forge/read_uses run return 0
execute if score @s mtn.kind matches 11 unless function mtnpc:forge/check_11 run return 0
execute if score @s mtn.kind matches 12 unless function mtnpc:forge/check_12 run return 0
execute if score @s mtn.kind matches 13 unless function mtnpc:forge/check_13 run return 0
execute if score @s mtn.kind matches 14 unless function mtnpc:forge/check_14 run return 0
execute if score @s mtn.kind matches 15 unless function mtnpc:forge/check_15 run return 0
execute if score @s mtn.kind matches 16 unless function mtnpc:forge/check_16 run return 0
execute if score @s mtn.kind matches 18 unless function mtnpc:forge/check_18 run return 0
scoreboard players set @s mtn.price 1
execute if data storage mtnpc:forge_tx item{id:"minecraft:diamond_pickaxe"} run return 1
execute if score @s mtn.kind matches 14 run return 1
execute if score @s mtn.kind matches 18 run scoreboard players add @s mtn.price 1
scoreboard players operation @s mtn.price += #active_uses mtn.sys
return 1
