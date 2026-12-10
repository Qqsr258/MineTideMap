execute positioned 75.5 78 71.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 75.50000000 78.00000000 71.50000000 -90 0
tag @s remove mt.walk3
tag @s add mt.walk1
scoreboard players set @s mt.dcode 1
scoreboard players set @s mt.dseg 7
scoreboard players set @s mt.dleft 42
