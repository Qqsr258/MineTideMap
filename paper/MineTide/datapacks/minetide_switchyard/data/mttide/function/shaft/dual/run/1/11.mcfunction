execute positioned 63.5 80 49.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 63.50000000 80.00000000 49.50000000 90 0
tag @s remove mt.walk4
tag @s add mt.walk2
scoreboard players set @s mt.dcode 2
scoreboard players set @s mt.dseg 12
scoreboard players set @s mt.dleft 6
