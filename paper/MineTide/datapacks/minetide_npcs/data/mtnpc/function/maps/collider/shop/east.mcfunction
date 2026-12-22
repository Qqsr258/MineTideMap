advancement revoke @s only mtnpc:shop/east
execute unless dimension mtarena:collider run return 0
execute positioned 108.5 78 84.5 unless entity @s[distance=..6] run return 0
execute at @s run function mtnpc:ui/open/shop_east
