execute positioned 39.5 78 90.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #w1 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 39.5 78 90.5 0 0
tag @s remove mt.walk2
tag @s add mt.walk3
scoreboard players set @s mt.dcode 3
scoreboard players set @s mt.dgate 1
scoreboard players set @s mt.dseg 41
scoreboard players set @s mt.dleft 6
