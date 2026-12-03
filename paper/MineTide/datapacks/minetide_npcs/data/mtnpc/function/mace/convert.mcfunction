execute unless data storage mtnpc:mace item{id:"minecraft:mace"} run return 0
scoreboard players set #mace_jump mtn.sys 0
execute if data storage mtnpc:mace item.components."minecraft:custom_data"{mt_mace_leap:1b} run scoreboard players set #mace_jump mtn.sys 1
execute if data storage mtnpc:mace item.components."minecraft:enchantments".levels."mtnpc:mace_leap" run scoreboard players set #mace_jump mtn.sys 1
scoreboard players set #mace_sharp mtn.sys 0
execute if data storage mtnpc:mace item.components."minecraft:enchantments".levels{"minecraft:sharpness":1} if data storage mtnpc:mace item.components."minecraft:unbreakable" unless data storage mtnpc:mace item.components."minecraft:custom_data".mtg_enchant_history[-1].wind_burst run scoreboard players set #mace_sharp mtn.sys 1
execute if data storage mtnpc:mace item.components."minecraft:enchantments".levels{"minecraft:sharpness":1} if data storage mtnpc:mace item.components."minecraft:custom_data".mtg_enchant_history[{sharpness:0}] run scoreboard players set #mace_sharp mtn.sys 1
execute if score #mace_jump mtn.sys matches 0 if score #mace_sharp mtn.sys matches 0 run return 0
data remove storage mtnpc:mace item.components."!minecraft:custom_data"
data remove storage mtnpc:mace item.components."!minecraft:enchantments"
execute if score #mace_jump mtn.sys matches 1 run function mtnpc:mace/remove_jump
execute if score #mace_sharp mtn.sys matches 1 run data remove storage mtnpc:mace item.components."minecraft:enchantments".levels."minecraft:sharpness"
scoreboard players set #mace_wind mtn.sys 0
execute if data storage mtnpc:mace item.components."minecraft:enchantments".levels."minecraft:wind_burst" store result score #mace_wind mtn.sys run data get storage mtnpc:mace item.components."minecraft:enchantments".levels."minecraft:wind_burst"
execute unless data storage mtnpc:mace item.components."minecraft:custom_data".mtg_enchant_history[-1].wind_burst unless data storage mtnpc:mace item.components."minecraft:custom_data".mtg_enchant_history[-1].sharpness run data modify storage mtnpc:mace item.components."minecraft:custom_data".mtg_enchant_history append value {}
execute unless data storage mtnpc:mace item.components."minecraft:custom_data".mtg_enchant_history[-1].wind_burst store result storage mtnpc:mace item.components."minecraft:custom_data".mtg_enchant_history[-1].wind_burst int 1 run scoreboard players get #mace_wind mtn.sys
data remove storage mtnpc:mace item.components."minecraft:custom_data".mtg_enchant_history[-1].sharpness
execute if score #mace_wind mtn.sys matches ..0 run data modify storage mtnpc:mace item.components."minecraft:enchantments".levels."minecraft:wind_burst" set value 1
scoreboard players set #mace_uses mtn.sys 0
scoreboard players set #mace_lost mtn.sys 0
execute if data storage mtnpc:mace item.components."minecraft:custom_data".minetide_forge_uses store result score #mace_uses mtn.sys run data get storage mtnpc:mace item.components."minecraft:custom_data".minetide_forge_uses
execute if data storage mtnpc:mace item.components."minecraft:custom_data".mtg_lost_enchants store result score #mace_lost mtn.sys run data get storage mtnpc:mace item.components."minecraft:custom_data".mtg_lost_enchants
scoreboard players add #mace_lost mtn.sys 1
execute if score #mace_uses mtn.sys < #mace_lost mtn.sys store result storage mtnpc:mace item.components."minecraft:custom_data".minetide_forge_uses int 1 run scoreboard players get #mace_lost mtn.sys
return 1
