execute if items entity @s container.* *[!minecraft:unbreakable,minecraft:max_damage|minecraft:custom_data~{mtgate:"switchyard_pull"}|minecraft:custom_data~{PublicBukkitValues:{"minetidespeedstick:speed_stick":1b}}] run function mtgame:kit/protect_container
execute if items entity @s armor.* *[!minecraft:unbreakable,minecraft:max_damage|minecraft:custom_data~{mtgate:"switchyard_pull"}|minecraft:custom_data~{PublicBukkitValues:{"minetidespeedstick:speed_stick":1b}}] run function mtgame:kit/protect_armor
execute if items entity @s weapon.offhand *[!minecraft:unbreakable,minecraft:max_damage|minecraft:custom_data~{mtgate:"switchyard_pull"}|minecraft:custom_data~{PublicBukkitValues:{"minetidespeedstick:speed_stick":1b}}] run function mtgame:kit/protect_weapon
execute if items entity @s container.* #mtgame:raw_metals run function mtgame:kit/refine_container
execute if items entity @s armor.* #mtgame:raw_metals run function mtgame:kit/refine_armor
execute if items entity @s weapon.offhand #mtgame:raw_metals run function mtgame:kit/refine_weapon
execute if items entity @s container.* minecraft:iron_boots[!minecraft:enchantments~[{enchantments:"minecraft:feather_falling",levels:{min:1}}]] run function mtgame:kit/innate_iron_boots_container
execute if items entity @s armor.* minecraft:iron_boots[!minecraft:enchantments~[{enchantments:"minecraft:feather_falling",levels:{min:1}}]] run function mtgame:kit/innate_iron_boots_armor
execute if items entity @s weapon.offhand minecraft:iron_boots[!minecraft:enchantments~[{enchantments:"minecraft:feather_falling",levels:{min:1}}]] run function mtgame:kit/innate_iron_boots_weapon
execute if items entity @s container.* minecraft:diamond_boots[!minecraft:enchantments~[{enchantments:"minecraft:feather_falling",levels:{min:2}}]] run function mtgame:kit/innate_diamond_boots_container
execute if items entity @s armor.* minecraft:diamond_boots[!minecraft:enchantments~[{enchantments:"minecraft:feather_falling",levels:{min:2}}]] run function mtgame:kit/innate_diamond_boots_armor
execute if items entity @s weapon.offhand minecraft:diamond_boots[!minecraft:enchantments~[{enchantments:"minecraft:feather_falling",levels:{min:2}}]] run function mtgame:kit/innate_diamond_boots_weapon
function mtgame:marker/deduplicate
tag @s add mtg.inventory_checked
tag @s remove mtg.gear_checked
