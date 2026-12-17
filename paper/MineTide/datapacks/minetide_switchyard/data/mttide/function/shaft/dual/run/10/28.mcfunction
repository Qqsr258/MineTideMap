execute positioned 72.5 78 100.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 72.5 78 100.5 90 0
tag @s remove mt.walk2
tag @s add mt.walk2
scoreboard players set @s mt.dcode 2
scoreboard players set @s mt.dgate 0
scoreboard players set @s mt.dseg 29
scoreboard players set @s mt.dleft 48
