execute positioned 68.5 79 56.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 68.5 79 56.5 90 0
tag @s remove mt.walk2
scoreboard players set @s mt.dcode 5
scoreboard players set @s mt.dgate 0
scoreboard players set @s mt.dseg 48
scoreboard players set @s mt.dleft 6
