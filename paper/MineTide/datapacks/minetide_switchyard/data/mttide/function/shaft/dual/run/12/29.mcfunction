execute positioned 26.5 78 82.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 26.5 78 82.5 -90 0
tag @s add mt.walk1
scoreboard players set @s mt.dcode 1
scoreboard players set @s mt.dgate 0
scoreboard players set @s mt.dseg 30
scoreboard players set @s mt.dleft 174
