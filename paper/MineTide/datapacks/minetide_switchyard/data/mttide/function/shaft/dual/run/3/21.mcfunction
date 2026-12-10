execute positioned 40.5 78 91.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #w1 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 40.50000000 78.00000000 91.50000000 180 0
scoreboard players set @s mt.dgate 1
scoreboard players set @s mt.dseg 22
scoreboard players set @s mt.dleft 12
