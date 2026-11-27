execute if data entity @s SelectedItem.components."minecraft:enchantments".levels."minecraft:fire_protection" run return run tellraw @s {"translate":"minetide.text.6144237ffcc4","fallback":"已有附魔与这项配方互斥，无法附魔。","color":"red","italic":false}
execute if data entity @s SelectedItem.components."minecraft:enchantments".levels."minecraft:blast_protection" run return run tellraw @s {"translate":"minetide.text.6144237ffcc4","fallback":"已有附魔与这项配方互斥，无法附魔。","color":"red","italic":false}
execute if data entity @s SelectedItem.components."minecraft:enchantments".levels."minecraft:projectile_protection" run return run tellraw @s {"translate":"minetide.text.6144237ffcc4","fallback":"已有附魔与这项配方互斥，无法附魔。","color":"red","italic":false}
scoreboard players set #can_improve mtn.sys 0
scoreboard players set #level mtn.sys 0
execute if data entity @s SelectedItem.components."minecraft:enchantments".levels."minecraft:protection" store result score #level mtn.sys run data get entity @s SelectedItem.components."minecraft:enchantments".levels."minecraft:protection"
execute if score #level mtn.sys matches ..3 run scoreboard players set #can_improve mtn.sys 1
execute if score #level mtn.sys matches ..3 run function mtnpc:forge/next_protection
scoreboard players operation #next_protection mtn.sys = #level mtn.sys
execute unless score #can_improve mtn.sys matches 1 run return run tellraw @s {"translate":"minetide.text.f7a2433f7d94","fallback":"这件装备已达到对应的附魔上限。","color":"gold","italic":false}
scoreboard players set #kind mtn.sys 11
function mtnpc:forge/order
