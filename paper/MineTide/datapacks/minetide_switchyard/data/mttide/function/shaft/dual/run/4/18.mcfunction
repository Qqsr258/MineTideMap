scoreboard players set @s mt.danchor 4
execute positioned 73.5 78 101.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #e2 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 73.50000000 78.00000000 101.50000000 -90 0
scoreboard players set @s mt.dseg 19
scoreboard players set @s mt.dleft 6
