execute if score #active_uses mtn.sys matches 2147483646.. run return run function mtnpc:forge/reject_count
scoreboard players set #can_improve mtn.sys 0
scoreboard players set #level mtn.sys 0
execute if data storage mtnpc:forge_tx item.components."minecraft:enchantments".levels."minecraft:wind_burst" store result score #level mtn.sys run data get storage mtnpc:forge_tx item.components."minecraft:enchantments".levels."minecraft:wind_burst"
execute if score #level mtn.sys matches ..0 run scoreboard players set #can_improve mtn.sys 1
execute if score #level mtn.sys matches ..0 run function mtnpc:forge/next_wind_burst
scoreboard players operation #next_wind_burst mtn.sys = #level mtn.sys
execute unless score #can_improve mtn.sys matches 1 run return run function mtnpc:forge/reject_cap
return 1
