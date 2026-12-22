advancement revoke @s only mtnpc:shop/north
execute unless dimension mtarena:reactor run return 0
execute positioned 18.5 77 12.5 unless entity @s[distance=..6] run return 0
execute at @s run function mtnpc:ui/open/shop_north
