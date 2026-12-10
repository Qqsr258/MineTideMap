execute unless entity @a[tag=mt_bow_candidate,distance=..12] run return 0
tag @a[tag=mt_bow_candidate,distance=..12,sort=nearest,limit=1] add mt_bow_target
tag @a[tag=mt_bow_target,distance=..12,limit=1] remove mt_bow_candidate
scoreboard players set #bow_visible mt.vec 0
scoreboard players set #bow_steps mt.vec 90
execute as @a[tag=mt_bow_target,distance=..12,limit=1] at @s anchored eyes positioned ^ ^ ^ anchored feet facing entity @e[type=minecraft:marker,tag=mt_bow_eye,distance=..16,limit=1] feet run function mttide:archer/sight
execute if score #bow_visible mt.vec matches 1 run function mttide:archer/shoot
tag @a[tag=mt_bow_target] remove mt_bow_target
execute unless entity @s[tag=mt_bow_fired] run return run function mttide:archer/choose
