scoreboard players set @s mt.hit 24
tag @s add mt_biting
execute as @a[tag=mt_goal,gamemode=!creative,gamemode=!spectator,distance=..1.85,limit=1] at @s anchored eyes positioned ^ ^ ^ anchored feet facing entity @e[type=minecraft:husk,tag=mt_tide,tag=mt_biting,distance=..5,limit=1] eyes run function mttide:combat/ray0
tag @s remove mt_biting
