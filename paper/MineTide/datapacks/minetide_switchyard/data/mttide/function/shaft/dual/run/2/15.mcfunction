scoreboard players set @s mt.danchor 3
execute positioned 54.5 78 101.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #w2 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 54.50000000 78.00000000 101.50000000 -90 0
scoreboard players set @s mt.dseg 16
scoreboard players set @s mt.dleft 6
