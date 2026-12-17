execute positioned 73.5 78 101.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #e2 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 73.5 78 101.5 90 0
tag @s remove mt.walk4
tag @s add mt.walk2
scoreboard players set @s mt.dcode 2
scoreboard players set @s mt.dgate 4
scoreboard players set @s mt.dseg 6
scoreboard players set @s mt.dleft 6
