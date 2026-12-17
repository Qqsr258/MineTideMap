execute positioned 78.5 78 70.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 78.5 78 70.5 -90 0
tag @s add mt.walk1
scoreboard players set @s mt.dcode 1
scoreboard players set @s mt.dgate 0
scoreboard players set @s mt.dseg 19
scoreboard players set @s mt.dleft 24
