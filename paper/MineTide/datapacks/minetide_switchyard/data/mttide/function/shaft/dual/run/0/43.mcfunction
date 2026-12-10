execute positioned 66.5 78 55.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 66.50000000 78.00000000 55.50000000 0 0
tag @s remove mt.walk2
tag @s add mt.walk3
scoreboard players set @s mt.dcode 3
scoreboard players set @s mt.dseg 44
scoreboard players set @s mt.dleft 18
