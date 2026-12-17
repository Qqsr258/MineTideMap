execute positioned 38.5 78 71.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 38.5 78 71.5 -90 0
tag @s remove mt.walk4
tag @s add mt.walk1
scoreboard players set @s mt.dcode 1
scoreboard players set @s mt.dgate 0
scoreboard players set @s mt.dseg 33
scoreboard players set @s mt.dleft 30
