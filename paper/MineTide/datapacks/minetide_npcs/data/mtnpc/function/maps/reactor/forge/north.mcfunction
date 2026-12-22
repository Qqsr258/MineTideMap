advancement revoke @s only mtnpc:forge/north
execute unless dimension mtarena:reactor run return 0
execute positioned 17.5 77 20.5 unless entity @s[distance=..6] run return 0
execute at @s run function mtnpc:ui/open/forge_north
