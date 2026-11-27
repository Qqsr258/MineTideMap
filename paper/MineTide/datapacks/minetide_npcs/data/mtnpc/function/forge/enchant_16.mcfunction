execute if data entity @s SelectedItem.components."minecraft:enchantments".levels."minecraft:silk_touch" run return run tellraw @s {"translate":"minetide.text.6144237ffcc4","fallback":"已有附魔与这项配方互斥，无法附魔。","color":"red","italic":false}
scoreboard players set #can_improve mtn.sys 0
scoreboard players set #level mtn.sys 0
execute if data entity @s SelectedItem.components."minecraft:enchantments".levels."minecraft:fortune" store result score #level mtn.sys run data get entity @s SelectedItem.components."minecraft:enchantments".levels."minecraft:fortune"
execute if score #level mtn.sys matches ..1 run scoreboard players set #can_improve mtn.sys 1
execute if score #level mtn.sys matches ..1 run function mtnpc:forge/next_diamond_fortune
scoreboard players operation #next_fortune mtn.sys = #level mtn.sys
execute unless score #can_improve mtn.sys matches 1 run return run tellraw @s {"translate":"minetide.text.f7a2433f7d94","fallback":"这件装备已达到对应的附魔上限。","color":"gold","italic":false}
scoreboard players set #kind mtn.sys 16
function mtnpc:forge/order
