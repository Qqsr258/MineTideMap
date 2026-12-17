execute positioned 58.5 80 66.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 58.5 80 66.5 0 0
tag @s add mt.walk3
scoreboard players set @s mt.dcode 3
scoreboard players set @s mt.dgate 0
scoreboard players set @s mt.dseg 14
scoreboard players set @s mt.dleft 12
