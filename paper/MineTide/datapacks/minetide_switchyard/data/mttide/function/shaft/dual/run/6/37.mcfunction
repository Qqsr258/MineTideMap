execute positioned 86.5 78 94.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #e1 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 86.5 78 94.5 180 0
tag @s remove mt.walk4
tag @s add mt.walk4
scoreboard players set @s mt.dcode 4
scoreboard players set @s mt.dgate 2
scoreboard players set @s mt.dseg 38
scoreboard players set @s mt.dleft 6
