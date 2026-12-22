advancement revoke @s only mtnpc:forge/east
execute unless dimension mtarena:reactor run return 0
execute positioned 110.5 77 107.5 unless entity @s[distance=..6] run return 0
execute at @s run function mtnpc:ui/open/forge_east
