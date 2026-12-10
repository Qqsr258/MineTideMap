scoreboard players set @s mt.danchor 3
execute positioned 47.5 86 77.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 47.50000000 86.00000000 77.50000000 180 0
tag @s remove mt.walk2
tag @s add mt.walk4
scoreboard players set @s mt.dcode 4
scoreboard players set @s mt.dseg 26
scoreboard players set @s mt.dleft 168
