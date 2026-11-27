execute unless entity @s[nbt={foodLevel:20}] run effect give @s minecraft:saturation 1 0 true
item modify entity @s armor.chest {function:"minecraft:set_enchantments",enchantments:{"mtgame:recovery_pulse":1}}
