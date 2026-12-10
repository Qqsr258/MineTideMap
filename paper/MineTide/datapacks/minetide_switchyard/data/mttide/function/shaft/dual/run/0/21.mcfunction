scoreboard players set @s mt.danchor 2
execute positioned 47.5 86 49.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 47.50000000 86.00000000 49.50000000 0 0
tag @s remove mt.walk2
tag @s add mt.walk3
scoreboard players set @s mt.dcode 3
scoreboard players set @s mt.dseg 22
scoreboard players set @s mt.dleft 168
