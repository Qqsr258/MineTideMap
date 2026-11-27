scoreboard players operation #pick mt.range = @s mt.pickpid
execute as @a[tag=mt_ready,distance=..8] if score @s mt.pid = #pick mt.range run tag @s add mt_goal
