execute positioned 87.5 78 100.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 87.5 78 100.5 0 0
tag @s remove mt.walk1
tag @s add mt.walk3
scoreboard players set @s mt.dcode 3
scoreboard players set @s mt.dgate 0
scoreboard players set @s mt.dseg 40
scoreboard players set @s mt.dleft 48
