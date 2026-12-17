execute positioned 55.5 78 100.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 55.5 78 100.5 -90 0
tag @s remove mt.walk1
tag @s add mt.walk1
scoreboard players set @s mt.dcode 1
scoreboard players set @s mt.dgate 0
scoreboard players set @s mt.dseg 31
scoreboard players set @s mt.dleft 54
