scoreboard players set #starget mt.ai 0
execute as @e[type=#mttide:runners,tag=mt_member,distance=0..] at @s run function mttide:mob/tick
tag @e[type=#mttide:runners,tag=mt_member,distance=0..] remove mt_member
