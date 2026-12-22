advancement revoke @s only mtnpc:shop/east
execute unless dimension mtarena:reactor run return 0
execute positioned 109.5 77 115.5 unless entity @s[distance=..6] run return 0
execute at @s run function mtnpc:ui/open/shop_east
