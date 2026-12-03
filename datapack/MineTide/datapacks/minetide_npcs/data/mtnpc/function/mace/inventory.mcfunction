execute if entity @s[tag=mtn.mace_scanning] run return 0
tag @s add mtn.mace_scanning
execute if items entity @s container.* minecraft:mace[minecraft:custom_data~{mt_mace_leap:1b}|minecraft:enchantments~[{enchantments:"mtnpc:mace_leap"}]|minecraft:enchantments~[{enchantments:"minecraft:sharpness",levels:1}]] run function mtnpc:mace/container
execute if items entity @s weapon.offhand minecraft:mace[minecraft:custom_data~{mt_mace_leap:1b}|minecraft:enchantments~[{enchantments:"mtnpc:mace_leap"}]|minecraft:enchantments~[{enchantments:"minecraft:sharpness",levels:1}]] run function mtnpc:mace/weapon
function mtgame:marker/retire_cooldown
data remove storage mtnpc:mace item
tag @s add mtn.mace_wind
tag @s remove mtn.mace_scanning
