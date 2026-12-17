execute positioned 56.5 78 83.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #w3 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 56.5 78 83.5 -90 0
tag @s remove mt.walk3
tag @s add mt.walk1
scoreboard players set @s mt.dcode 1
scoreboard players set @s mt.dgate 5
scoreboard players set @s mt.dseg 33
scoreboard players set @s mt.dleft 6
