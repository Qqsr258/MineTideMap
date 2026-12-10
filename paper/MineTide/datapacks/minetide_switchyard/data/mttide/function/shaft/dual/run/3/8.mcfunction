scoreboard players set @s mt.danchor 5
execute positioned 83.5 78 71.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #e4 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 83.50000000 78.00000000 71.50000000 -90 0
scoreboard players set @s mt.dseg 9
scoreboard players set @s mt.dleft 6
