scoreboard players set @s mt.danchor 2
execute positioned 44.5 78 71.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #w4 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 44.50000000 78.00000000 71.50000000 -90 0
scoreboard players set @s mt.dseg 26
scoreboard players set @s mt.dleft 6
