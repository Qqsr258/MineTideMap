execute positioned 78.5 86 52.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 78.50000000 86.00000000 52.50000000 90 0
tag @s remove mt.walk3
tag @s add mt.walk2
scoreboard players set @s mt.dcode 2
scoreboard players set @s mt.dseg 27
scoreboard players set @s mt.dleft 84
