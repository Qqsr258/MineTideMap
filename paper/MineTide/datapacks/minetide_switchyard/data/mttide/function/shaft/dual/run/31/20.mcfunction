execute positioned 78.5 86 51.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 78.5 86 51.5 0 0
tag @s remove mt.walk1
tag @s add mt.walk3
scoreboard players set @s mt.dcode 3
scoreboard players set @s mt.dgate 0
scoreboard players set @s mt.dseg 21
scoreboard players set @s mt.dleft 240
