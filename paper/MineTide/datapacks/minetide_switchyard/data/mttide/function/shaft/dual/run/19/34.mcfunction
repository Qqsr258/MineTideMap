execute positioned 44.5 78 71.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #w4 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 44.5 78 71.5 180 0
tag @s remove mt.walk1
tag @s add mt.walk4
scoreboard players set @s mt.dcode 4
scoreboard players set @s mt.dgate 7
scoreboard players set @s mt.dseg 35
scoreboard players set @s mt.dleft 6
