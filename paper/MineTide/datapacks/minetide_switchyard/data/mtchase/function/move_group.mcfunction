scoreboard players set #destination mt.chase 0
tag @s add mt_goal
scoreboard players operation #pid mt.chase = @s mt.pid
scoreboard players set #applied_power mt.chase -1
execute if entity @s[gamemode=!spectator,gamemode=!creative,tag=!mtg.down] at @s unless predicate mttide:in_team_base as @e[type=husk,tag=mt.dual_chasing,tag=!mt.dual_air,distance=..1.85,scores={mt.hit=..0}] if score @s mt.target = #pid mt.chase at @s run function mttide:combat/strike
tag @s remove mt_goal
