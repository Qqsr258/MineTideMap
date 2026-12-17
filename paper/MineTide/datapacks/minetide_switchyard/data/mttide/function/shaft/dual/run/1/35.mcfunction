execute positioned 34.5 86 79.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 34.5 86 79.5 -90 0
tag @s remove mt.walk4
tag @s add mt.walk1
scoreboard players set @s mt.dcode 1
scoreboard players set @s mt.dgate 0
scoreboard players set @s mt.dseg 36
scoreboard players set @s mt.dleft 48
