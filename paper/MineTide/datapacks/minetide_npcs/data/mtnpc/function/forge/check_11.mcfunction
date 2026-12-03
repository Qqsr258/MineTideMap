execute if data storage mtnpc:forge_tx item.components."minecraft:enchantments".levels."minecraft:fire_protection" run return run function mtnpc:forge/reject_conflict
execute if data storage mtnpc:forge_tx item.components."minecraft:enchantments".levels."minecraft:blast_protection" run return run function mtnpc:forge/reject_conflict
execute if data storage mtnpc:forge_tx item.components."minecraft:enchantments".levels."minecraft:projectile_protection" run return run function mtnpc:forge/reject_conflict
scoreboard players set #can_improve mtn.sys 0
scoreboard players set #level mtn.sys 0
execute if data storage mtnpc:forge_tx item.components."minecraft:enchantments".levels."minecraft:protection" store result score #level mtn.sys run data get storage mtnpc:forge_tx item.components."minecraft:enchantments".levels."minecraft:protection"
execute if score #level mtn.sys matches ..3 run scoreboard players set #can_improve mtn.sys 1
execute if score #level mtn.sys matches ..3 run function mtnpc:forge/next_protection
scoreboard players operation #next_protection mtn.sys = #level mtn.sys
execute unless score #can_improve mtn.sys matches 1 run return run function mtnpc:forge/reject_cap
return 1
