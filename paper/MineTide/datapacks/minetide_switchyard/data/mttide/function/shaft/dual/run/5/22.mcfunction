execute positioned 40.5 78 83.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 40.50000000 78.00000000 83.50000000 180 0
tag @s remove mt.walk2
tag @s add mt.walk4
scoreboard players set @s mt.dcode 4
scoreboard players set @s mt.dseg 23
scoreboard players set @s mt.dleft 72
