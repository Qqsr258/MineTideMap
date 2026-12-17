execute positioned 40.5 78 89.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #w1 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 40.5 78 89.5 0 0
tag @s remove mt.walk3
tag @s add mt.walk3
scoreboard players set @s mt.dcode 3
scoreboard players set @s mt.dgate 1
scoreboard players set @s mt.dseg 36
scoreboard players set @s mt.dleft 12
