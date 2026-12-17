execute positioned 72.5 78 101.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #e2 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 72.5 78 101.5 -90 0
tag @s remove mt.walk1
tag @s add mt.walk1
scoreboard players set @s mt.dcode 1
scoreboard players set @s mt.dgate 4
scoreboard players set @s mt.dseg 37
scoreboard players set @s mt.dleft 12
