tag @s remove mt.dual_chasing
scoreboard players set @s mt.mode 0
scoreboard players set @s mt.target 0
scoreboard players set @s mt.miss 0
execute unless entity @s[tag=mt.dual_air] run function mttide:shaft/rejoin
