execute positioned 40.5 78 89.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #w1 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 40.50000000 78.00000000 89.50000000 0 0
scoreboard players set @s mt.dgate 1
scoreboard players set @s mt.dseg 12
scoreboard players set @s mt.dleft 12
