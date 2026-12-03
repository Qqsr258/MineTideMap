execute if score #active_uses mtn.sys matches 1.. run return run function mtnpc:forge/reject_limit
scoreboard players set #can_improve mtn.sys 0
scoreboard players set #level mtn.sys 0
execute if data storage mtnpc:forge_tx item.components."minecraft:enchantments".levels."minecraft:power" store result score #level mtn.sys run data get storage mtnpc:forge_tx item.components."minecraft:enchantments".levels."minecraft:power"
execute if score #level mtn.sys matches ..0 run scoreboard players set #can_improve mtn.sys 1
execute unless score #level mtn.sys matches 1 run function mtnpc:forge/next_power
scoreboard players operation #next_power mtn.sys = #level mtn.sys
scoreboard players set #level mtn.sys 0
execute if data storage mtnpc:forge_tx item.components."minecraft:enchantments".levels."minecraft:quick_charge" store result score #level mtn.sys run data get storage mtnpc:forge_tx item.components."minecraft:enchantments".levels."minecraft:quick_charge"
execute if score #level mtn.sys matches ..1 run scoreboard players set #can_improve mtn.sys 1
execute unless score #level mtn.sys matches 2 run function mtnpc:forge/next_quick_charge
scoreboard players operation #next_quick_charge mtn.sys = #level mtn.sys
execute unless score #can_improve mtn.sys matches 1 run return run function mtnpc:forge/reject_cap
return 1
