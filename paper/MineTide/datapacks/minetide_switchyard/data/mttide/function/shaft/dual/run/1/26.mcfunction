scoreboard players set @s mt.danchor 2
execute positioned 47.5 86 49.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 47.50000000 86.00000000 49.50000000 -90 0
tag @s remove mt.walk4
tag @s add mt.walk1
scoreboard players set @s mt.dcode 1
scoreboard players set @s mt.dseg 27
scoreboard players set @s mt.dleft 60
