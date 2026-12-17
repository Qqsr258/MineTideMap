execute positioned 86.5 78 92.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 86.5 78 92.5 180 0
tag @s remove mt.walk4
tag @s add mt.walk4
scoreboard players set @s mt.dcode 4
scoreboard players set @s mt.dgate 0
scoreboard players set @s mt.dseg 5
scoreboard players set @s mt.dleft 54
