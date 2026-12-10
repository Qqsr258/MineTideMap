scoreboard players set @s mt.danchor 4
execute positioned 79.5 86 77.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 79.50000000 86.00000000 77.50000000 90 0
tag @s remove mt.walk3
tag @s add mt.walk2
scoreboard players set @s mt.dcode 2
scoreboard players set @s mt.dseg 25
scoreboard players set @s mt.dleft 192
