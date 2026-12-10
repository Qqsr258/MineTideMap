scoreboard players set #destination mt.chase 0
tag @s add mt_goal
scoreboard players operation #pid mt.chase = @s mt.pid
execute as @e[type=husk,tag=mt.dual_chasing,tag=!mt.dual_air] if score @s mt.target = #pid mt.chase at @s unless entity @a[tag=mt_goal,distance=..1.15,limit=1] facing entity @a[tag=mt_goal,limit=1] feet rotated ~ 0 run function mtchase:walk_one
tag @s remove mt_goal
