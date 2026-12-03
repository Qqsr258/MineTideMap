execute if score #active_uses mtn.sys matches 1.. run return run function mtnpc:forge/reject_limit
execute if data storage mtnpc:forge_tx item.components."minecraft:enchantments".levels."minecraft:silk_touch" run return run function mtnpc:forge/reject_conflict
scoreboard players set #can_improve mtn.sys 0
scoreboard players set #level mtn.sys 0
execute if data storage mtnpc:forge_tx item.components."minecraft:enchantments".levels."minecraft:efficiency" store result score #level mtn.sys run data get storage mtnpc:forge_tx item.components."minecraft:enchantments".levels."minecraft:efficiency"
execute if score #level mtn.sys matches ..4 run scoreboard players set #can_improve mtn.sys 1
execute if score #level mtn.sys matches ..4 run function mtnpc:forge/next_efficiency
scoreboard players operation #next_efficiency mtn.sys = #level mtn.sys
scoreboard players set #level mtn.sys 0
execute if data storage mtnpc:forge_tx item.components."minecraft:enchantments".levels."minecraft:fortune" store result score #level mtn.sys run data get storage mtnpc:forge_tx item.components."minecraft:enchantments".levels."minecraft:fortune"
execute if score #level mtn.sys matches ..1 run scoreboard players set #can_improve mtn.sys 1
execute if score #level mtn.sys matches ..1 run function mtnpc:forge/next_diamond_fortune
scoreboard players operation #next_fortune mtn.sys = #level mtn.sys
execute unless score #can_improve mtn.sys matches 1 run return run function mtnpc:forge/reject_cap
return 1
