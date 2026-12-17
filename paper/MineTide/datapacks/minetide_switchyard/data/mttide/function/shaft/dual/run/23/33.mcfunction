execute positioned 83.5 78 70.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #e4 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 83.5 78 70.5 90 0
tag @s remove mt.walk4
tag @s add mt.walk2
scoreboard players set @s mt.dcode 2
scoreboard players set @s mt.dgate 8
scoreboard players set @s mt.dseg 34
scoreboard players set @s mt.dleft 6
