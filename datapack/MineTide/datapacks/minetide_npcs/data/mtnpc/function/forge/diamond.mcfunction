data modify storage mtnpc:forge_tx item set from entity @s SelectedItem
execute unless function mtnpc:forge/read_uses run return 0
execute if items entity @s weapon.mainhand minecraft:diamond_pickaxe[minecraft:enchantments~[{enchantments:"minecraft:fortune",levels:1}]] if score #active_uses mtn.sys matches 1.. run return run function mtnpc:forge/enchant_16
execute if items entity @s weapon.mainhand minecraft:diamond_pickaxe run return run function mtnpc:forge/enchant_15
execute if items entity @s weapon.mainhand #mtnpc:armor run return run function mtnpc:forge/enchant_11
execute if items entity @s weapon.mainhand #mtnpc:smith_melee run return run function mtnpc:forge/enchant_12
execute if items entity @s weapon.mainhand #minecraft:pickaxes run return run function mtnpc:forge/enchant_13
execute if items entity @s weapon.mainhand minecraft:crossbow run return run function mtnpc:forge/enchant_14
execute if items entity @s weapon.mainhand minecraft:mace run return run function mtnpc:forge/enchant_18
tellraw @s {"translate":"minetide.text.64547a453613","fallback":"主手持护甲、剑、斧、重锤、镐或弩，潜行右键附魔。","color":"gold","italic":false}
