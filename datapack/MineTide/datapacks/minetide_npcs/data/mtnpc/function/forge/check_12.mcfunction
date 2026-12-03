execute if data storage mtnpc:forge_tx item.components."minecraft:enchantments".levels."minecraft:smite" run return run function mtnpc:forge/reject_conflict
execute if data storage mtnpc:forge_tx item.components."minecraft:enchantments".levels."minecraft:bane_of_arthropods" run return run function mtnpc:forge/reject_conflict
execute if data storage mtnpc:forge_tx item.components."minecraft:enchantments".levels."minecraft:impaling" run return run function mtnpc:forge/reject_conflict
execute if data storage mtnpc:forge_tx item.components."minecraft:enchantments".levels."minecraft:density" run return run function mtnpc:forge/reject_conflict
execute if data storage mtnpc:forge_tx item.components."minecraft:enchantments".levels."minecraft:breach" run return run function mtnpc:forge/reject_conflict
scoreboard players set #can_improve mtn.sys 0
scoreboard players set #level mtn.sys 0
execute if data storage mtnpc:forge_tx item.components."minecraft:enchantments".levels."minecraft:sharpness" store result score #level mtn.sys run data get storage mtnpc:forge_tx item.components."minecraft:enchantments".levels."minecraft:sharpness"
execute if score #level mtn.sys matches ..0 run scoreboard players set #can_improve mtn.sys 1
execute if score #level mtn.sys matches ..0 run function mtnpc:forge/next_sharpness
scoreboard players operation #next_sharpness mtn.sys = #level mtn.sys
execute unless score #can_improve mtn.sys matches 1 run return run function mtnpc:forge/reject_cap
return 1
