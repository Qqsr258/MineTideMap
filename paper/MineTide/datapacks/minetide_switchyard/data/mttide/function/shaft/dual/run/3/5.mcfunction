execute positioned 60.5 79 57.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 60.5 79 57.5 90 0
tag @s add mt.walk2
scoreboard players set @s mt.dcode 2
scoreboard players set @s mt.dgate 0
scoreboard players set @s mt.dseg 6
scoreboard players set @s mt.dleft 6
