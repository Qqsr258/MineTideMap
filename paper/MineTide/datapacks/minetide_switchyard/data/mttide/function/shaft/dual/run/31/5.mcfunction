execute positioned 62.5 80 57.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 62.5 80 57.5 180 0
tag @s remove mt.walk2
scoreboard players set @s mt.dcode 5
scoreboard players set @s mt.dgate 0
scoreboard players set @s mt.dseg 6
scoreboard players set @s mt.dleft 6
