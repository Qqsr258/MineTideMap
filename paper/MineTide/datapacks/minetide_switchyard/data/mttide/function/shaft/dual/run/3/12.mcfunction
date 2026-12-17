execute positioned 58.5 81 65.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 58.5 81 65.5 0 0
tag @s remove mt.walk3
scoreboard players set @s mt.dcode 5
scoreboard players set @s mt.dgate 0
scoreboard players set @s mt.dseg 13
scoreboard players set @s mt.dleft 6
