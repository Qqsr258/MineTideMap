execute positioned 87.5 78 92.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #e1 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 87.50000000 78.00000000 92.50000000 0 0
scoreboard players set @s mt.dgate 2
scoreboard players set @s mt.dseg 12
scoreboard players set @s mt.dleft 12
