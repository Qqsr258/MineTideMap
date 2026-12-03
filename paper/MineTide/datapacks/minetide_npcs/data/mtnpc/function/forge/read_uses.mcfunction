scoreboard players set #uses mtn.sys 0
scoreboard players set #lost_uses mtn.sys 0
execute if data storage mtnpc:forge_tx item.components."minecraft:custom_data".minetide_forge_uses store result score #uses mtn.sys run data get storage mtnpc:forge_tx item.components."minecraft:custom_data".minetide_forge_uses
execute if data storage mtnpc:forge_tx item.components."minecraft:custom_data".mtg_lost_enchants store result score #lost_uses mtn.sys run data get storage mtnpc:forge_tx item.components."minecraft:custom_data".mtg_lost_enchants
execute unless score #uses mtn.sys matches 0..2147483646 run return run function mtnpc:forge/reject_count
execute unless score #lost_uses mtn.sys matches 0.. run return run function mtnpc:forge/reject_count
execute if score #lost_uses mtn.sys > #uses mtn.sys run return run function mtnpc:forge/reject_count
scoreboard players operation #active_uses mtn.sys = #uses mtn.sys
scoreboard players operation #active_uses mtn.sys -= #lost_uses mtn.sys
return 1
