scoreboard players set @s mt.danchor 5
execute positioned 66.5 78 60.5 unless entity @s[distance=..0.96] run return run function mttide:shaft/rejoin
tp @s 66.50000000 78.00000000 60.50000000 90 0
scoreboard players set @s mt.dgate 0
tag @s add mt.walk2
scoreboard players set @s mt.dcode 2
scoreboard players set @s mt.dseg 1
execute unless entity @s[tag=mt.walk] run scoreboard players add #walkers mt.dseg 1
tag @s add mt.walk
scoreboard players set @s mt.dleft 6
