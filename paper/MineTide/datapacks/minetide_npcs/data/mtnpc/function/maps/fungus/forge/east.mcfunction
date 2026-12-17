advancement revoke @s only mtnpc:forge/east
execute unless dimension minecraft:overworld run return 0
execute positioned 111.5 77 140.5 unless entity @s[distance=..6] run return 0
execute at @s run function mtnpc:ui/open/forge_east
