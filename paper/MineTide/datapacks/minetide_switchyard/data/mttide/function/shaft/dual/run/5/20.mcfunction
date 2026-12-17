execute positioned 83.5 78 70.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #e4 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 83.5 78 70.5 0 0
tag @s remove mt.walk1
tag @s add mt.walk3
scoreboard players set @s mt.dcode 3
scoreboard players set @s mt.dgate 8
scoreboard players set @s mt.dseg 21
scoreboard players set @s mt.dleft 6
