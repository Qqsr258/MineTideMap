execute unless block ~ ~ ~ #mttide:archer_clear run return 0
execute if entity @e[type=minecraft:marker,tag=mt_bow_eye,distance=..0.101,limit=1] run return run scoreboard players set #bow_visible mt.vec 1
scoreboard players remove #bow_steps mt.vec 1
execute if score #bow_steps mt.vec matches 1.. positioned ^ ^ ^0.16 run function mttide:archer/ray
