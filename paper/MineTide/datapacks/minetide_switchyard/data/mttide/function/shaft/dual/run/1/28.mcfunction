execute positioned 57.5 86 50.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 57.50000000 86.00000000 50.50000000 -90 0
tag @s remove mt.walk3
tag @s add mt.walk1
scoreboard players set @s mt.dcode 1
scoreboard players set @s mt.dseg 29
scoreboard players set @s mt.dleft 36
