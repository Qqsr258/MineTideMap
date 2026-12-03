execute if score #active_uses mtn.sys matches 1.. run return run tellraw @s {"translate":"minetide.text.4c37fe70b4ab","fallback":"这件装备的铁匠附魔次数已用完。","color":"gold","italic":false}
scoreboard players set #can_improve mtn.sys 0
scoreboard players set #level mtn.sys 0
execute if data entity @s SelectedItem.components."minecraft:enchantments".levels."minecraft:power" store result score #level mtn.sys run data get entity @s SelectedItem.components."minecraft:enchantments".levels."minecraft:power"
execute if score #level mtn.sys matches ..0 run scoreboard players set #can_improve mtn.sys 1
execute unless score #level mtn.sys matches 1 run function mtnpc:forge/next_power
scoreboard players operation #next_power mtn.sys = #level mtn.sys
scoreboard players set #level mtn.sys 0
execute if data entity @s SelectedItem.components."minecraft:enchantments".levels."minecraft:quick_charge" store result score #level mtn.sys run data get entity @s SelectedItem.components."minecraft:enchantments".levels."minecraft:quick_charge"
execute if score #level mtn.sys matches ..1 run scoreboard players set #can_improve mtn.sys 1
execute unless score #level mtn.sys matches 2 run function mtnpc:forge/next_quick_charge
scoreboard players operation #next_quick_charge mtn.sys = #level mtn.sys
execute unless score #can_improve mtn.sys matches 1 run return run tellraw @s {"translate":"minetide.text.f7a2433f7d94","fallback":"这件装备已达到对应的附魔上限。","color":"gold","italic":false}
scoreboard players set #kind mtn.sys 14
function mtnpc:forge/order
