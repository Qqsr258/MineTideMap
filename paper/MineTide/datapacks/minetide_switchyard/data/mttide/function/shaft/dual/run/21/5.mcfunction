execute positioned 56.5 78 83.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #w3 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 56.5 78 83.5 180 0
tag @s remove mt.walk1
tag @s add mt.walk4
scoreboard players set @s mt.dcode 4
scoreboard players set @s mt.dgate 5
scoreboard players set @s mt.dseg 6
scoreboard players set @s mt.dleft 6
