$execute unless data storage mtnpc:orders entries.p$(id){id:"minecraft:bow"} run return 0
$data modify storage mtnpc:crossbow item set from storage mtnpc:orders entries.p$(id)
execute at @s summon minecraft:armor_stand run function mtnpc:forge/convert_old_bow
execute unless data storage mtnpc:crossbow item{id:"minecraft:crossbow"} run return 0
$data modify storage mtnpc:orders entries.p$(id) set from storage mtnpc:crossbow item
execute if score @s mtn.id = #north_owner mtn.sys run function mtnpc:forge/display_north with storage mtnpc:crossbow args
execute if score @s mtn.id = #east_owner mtn.sys run function mtnpc:forge/display_east with storage mtnpc:crossbow args
execute if score @s mtn.time matches -1 if data storage mtnpc:crossbow item.components."minecraft:custom_data"{minetide_forge_uses:1} run function mtnpc:forge/cancel_old_tier
data remove storage mtnpc:crossbow item
