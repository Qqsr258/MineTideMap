advancement revoke @s only mtnpc:forge/north
execute unless dimension minecraft:overworld run return 0
execute positioned 49.5 77 140.5 unless entity @s[distance=..6] run return 0
execute at @s run function mtnpc:ui/open/forge_north
