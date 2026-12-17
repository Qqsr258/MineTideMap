advancement revoke @s only mtnpc:shop/east
execute unless dimension minecraft:overworld run return 0
execute positioned 105.5 77 146.5 unless entity @s[distance=..6] run return 0
execute at @s run function mtnpc:ui/open/shop_east
