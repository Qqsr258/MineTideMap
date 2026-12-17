execute positioned 62.5 80 51.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 62.5 80 51.5 180 0
tag @s add mt.walk4
scoreboard players set @s mt.dcode 4
scoreboard players set @s mt.dgate 0
scoreboard players set @s mt.dseg 12
scoreboard players set @s mt.dleft 6
