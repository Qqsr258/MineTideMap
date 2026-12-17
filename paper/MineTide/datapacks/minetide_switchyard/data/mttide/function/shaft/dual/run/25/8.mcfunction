execute positioned 71.5 78 82.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
execute unless score #e3 mt.gate matches 1 run return run function mttide:shaft/rejoin
tp @s 71.5 78 82.5 90 0
tag @s remove mt.walk4
tag @s add mt.walk2
scoreboard players set @s mt.dcode 2
scoreboard players set @s mt.dgate 6
scoreboard players set @s mt.dseg 9
scoreboard players set @s mt.dleft 6
