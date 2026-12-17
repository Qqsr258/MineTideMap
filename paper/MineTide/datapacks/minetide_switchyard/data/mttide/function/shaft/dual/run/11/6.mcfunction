execute positioned 54.5 78 102.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #w2 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 54.5 78 102.5 180 0
tag @s remove mt.walk1
tag @s add mt.walk4
scoreboard players set @s mt.dcode 4
scoreboard players set @s mt.dgate 3
scoreboard players set @s mt.dseg 7
scoreboard players set @s mt.dleft 6
