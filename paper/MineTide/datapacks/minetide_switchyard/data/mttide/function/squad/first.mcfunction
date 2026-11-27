scoreboard players set #starget mt.ai 0
scoreboard players set #smiss mt.ai 0
scoreboard players set #scool mt.ai 0
execute as @e[type=husk,tag=mt_member,scores={mt.cool=1..}] run scoreboard players operation #scool mt.ai > @s mt.cool
execute as @e[type=husk,tag=mt_member,scores={mt.mode=1..3,mt.target=1..},limit=1] run function mttide:squad/inherit
