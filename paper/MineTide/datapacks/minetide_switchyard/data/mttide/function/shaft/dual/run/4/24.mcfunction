execute positioned 79.5 86 52.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 79.5 86 52.5 0 0
tag @s remove mt.walk2
tag @s add mt.walk3
scoreboard players set @s mt.dcode 3
scoreboard players set @s mt.dgate 0
scoreboard players set @s mt.dseg 25
scoreboard players set @s mt.dleft 150
