execute positioned 53.5 78 55.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 53.50000000 78.00000000 55.50000000 -90 0
tag @s remove mt.walk4
tag @s add mt.walk1
scoreboard players set @s mt.dcode 1
scoreboard players set @s mt.dseg 29
scoreboard players set @s mt.dleft 72
