execute positioned 55.5 78 101.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #w2 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 55.5 78 101.5 90 0
tag @s remove mt.walk2
tag @s add mt.walk2
scoreboard players set @s mt.dcode 2
scoreboard players set @s mt.dgate 3
scoreboard players set @s mt.dseg 34
scoreboard players set @s mt.dleft 12
