execute positioned 84.5 78 71.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #e4 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 84.5 78 71.5 90 0
tag @s remove mt.walk2
tag @s add mt.walk2
scoreboard players set @s mt.dcode 2
scoreboard players set @s mt.dgate 8
scoreboard players set @s mt.dseg 32
scoreboard players set @s mt.dleft 6
