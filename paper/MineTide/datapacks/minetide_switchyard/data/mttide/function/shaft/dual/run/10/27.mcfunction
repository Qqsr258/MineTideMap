execute positioned 74.5 78 100.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #e2 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 74.5 78 100.5 90 0
tag @s remove mt.walk2
tag @s add mt.walk2
scoreboard players set @s mt.dcode 2
scoreboard players set @s mt.dgate 4
scoreboard players set @s mt.dseg 28
scoreboard players set @s mt.dleft 12
