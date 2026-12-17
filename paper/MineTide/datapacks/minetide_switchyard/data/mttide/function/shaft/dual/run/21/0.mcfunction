execute positioned 40.5 78 108.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 40.5 78 108.5 180 0
execute unless entity @s[tag=mt.walk] run scoreboard players add #walkers mt.dseg 1
tag @s add mt.walk
tag @s add mt.walk4
scoreboard players set @s mt.dcode 4
scoreboard players set @s mt.dgate 0
scoreboard players set @s mt.dseg 1
scoreboard players set @s mt.dleft 102
