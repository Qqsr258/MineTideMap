scoreboard players set @s mt.danchor 3
execute positioned 56.5 78 83.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #w3 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 56.50000000 78.00000000 83.50000000 -90 0
scoreboard players set @s mt.dseg 14
scoreboard players set @s mt.dleft 6
