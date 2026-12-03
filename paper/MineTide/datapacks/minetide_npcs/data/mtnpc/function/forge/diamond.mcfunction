scoreboard players set #uses mtn.sys 0
execute if data entity @s SelectedItem.components."minecraft:custom_data".minetide_forge_uses store result score #uses mtn.sys run data get entity @s SelectedItem.components."minecraft:custom_data".minetide_forge_uses
execute unless score #uses mtn.sys matches 0..2147483646 run return run tellraw @s {"translate":"minetide.text.c195e7e9f669","fallback":"无法读取这件装备的附魔次数。","color":"red","italic":false}
scoreboard players operation #active_uses mtn.sys = #uses mtn.sys
scoreboard players set #lost_uses mtn.sys 0
execute if data entity @s SelectedItem.components."minecraft:custom_data".mtg_lost_enchants store result score #lost_uses mtn.sys run data get entity @s SelectedItem.components."minecraft:custom_data".mtg_lost_enchants
scoreboard players operation #active_uses mtn.sys -= #lost_uses mtn.sys
execute if items entity @s weapon.mainhand minecraft:diamond_pickaxe[minecraft:enchantments~[{enchantments:"minecraft:fortune",levels:1}]] if score #active_uses mtn.sys matches 1.. run return run function mtnpc:forge/enchant_16
execute if items entity @s weapon.mainhand minecraft:diamond_pickaxe run return run function mtnpc:forge/enchant_15
execute if items entity @s weapon.mainhand #mtnpc:armor run return run function mtnpc:forge/enchant_11
execute if items entity @s weapon.mainhand #mtnpc:smith_melee run return run function mtnpc:forge/enchant_12
execute if items entity @s weapon.mainhand #minecraft:pickaxes run return run function mtnpc:forge/enchant_13
execute if items entity @s weapon.mainhand minecraft:crossbow run return run function mtnpc:forge/enchant_14
tellraw @s {"translate":"minetide.text.64547a453613","fallback":"主手持护甲、剑、斧、重锤、镐或弩，潜行右键附魔。","color":"gold","italic":false}
