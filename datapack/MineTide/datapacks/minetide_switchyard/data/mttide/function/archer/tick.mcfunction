scoreboard players remove @s mt.vec 1
execute if score @s mt.vec matches 1.. run return 0
scoreboard players set @s mt.vec 5
execute if predicate mttide:in_team_base run return 0
execute unless entity @a[tag=mt_ready,distance=..12,sort=nearest,limit=1] run return 0
tag @s add mt_bow_request
advancement revoke @a[tag=mt_ready,distance=..12,sort=nearest,limit=1] only mttide:archer/request
advancement grant @a[tag=mt_ready,distance=..12,sort=nearest,limit=1] only mttide:archer/request
advancement revoke @a[tag=mt_ready,distance=..12,sort=nearest,limit=1] only mttide:archer/request
tag @s remove mt_bow_request
execute unless entity @s[tag=mt_bow_native] run function mttide:archer/vanilla
tag @s remove mt_bow_native
execute unless entity @s[tag=mt_bow_fired] run return 0
tag @s remove mt_bow_fired
execute store result score #bow_diff mt.vec run difficulty
scoreboard players set @s mt.vec 60
execute if score #bow_diff mt.vec matches 3 run scoreboard players set @s mt.vec 40
