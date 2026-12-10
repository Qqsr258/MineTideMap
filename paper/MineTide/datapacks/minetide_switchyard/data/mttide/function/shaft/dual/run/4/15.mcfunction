execute positioned 63.5 78 83.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 63.50000000 78.00000000 83.50000000 0 0
tag @s remove mt.walk1
tag @s add mt.walk3
scoreboard players set @s mt.dcode 3
scoreboard players set @s mt.dseg 16
scoreboard players set @s mt.dleft 108
