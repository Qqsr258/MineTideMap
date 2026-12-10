execute positioned 65.5 78 60.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 65.50000000 78.00000000 60.50000000 -90 0
tag @s remove mt.walk3
tag @s add mt.walk1
scoreboard players set @s mt.dcode 1
scoreboard players set @s mt.dseg 47
scoreboard players set @s mt.dleft 6
