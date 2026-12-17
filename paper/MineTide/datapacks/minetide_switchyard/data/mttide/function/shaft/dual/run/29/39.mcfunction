execute positioned 88.5 78 92.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #e1 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 88.5 78 92.5 0 0
tag @s remove mt.walk3
tag @s add mt.walk3
scoreboard players set @s mt.dcode 3
scoreboard players set @s mt.dgate 2
scoreboard players set @s mt.dseg 40
scoreboard players set @s mt.dleft 12
