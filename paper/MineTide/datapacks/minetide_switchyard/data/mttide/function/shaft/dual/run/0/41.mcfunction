execute positioned 68.5 78 54.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 68.50000000 78.00000000 54.50000000 0 0
tag @s remove mt.walk1
tag @s add mt.walk3
scoreboard players set @s mt.dcode 3
scoreboard players set @s mt.dseg 42
scoreboard players set @s mt.dleft 6
