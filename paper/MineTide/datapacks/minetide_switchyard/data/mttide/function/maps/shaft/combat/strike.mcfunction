scoreboard players set @s mt.hit 24
execute if score @s mt.tier <= #applied_tier mt.chase run return 0
execute unless score #damage_tier mt.chase = @s mt.tier run function mtchase:damage_tier
execute anchored eyes positioned ^ ^ ^ anchored feet facing entity @a[tag=mt_goal,limit=1] eyes if block ^ ^ ^0.0 #mttide:sight if block ^ ^ ^0.2 #mttide:sight if block ^ ^ ^0.4 #mttide:sight if block ^ ^ ^0.6 #mttide:sight if block ^ ^ ^0.8 #mttide:sight if block ^ ^ ^1.0 #mttide:sight if block ^ ^ ^1.2 #mttide:sight if block ^ ^ ^1.4 #mttide:sight if block ^ ^ ^1.6 #mttide:sight if block ^ ^ ^1.8 #mttide:sight if block ^ ^ ^2.0 #mttide:sight run return run function mtchase:hit with storage mtchase:q damage
tag @s add mt_biting
execute as @a[tag=mt_goal,gamemode=!creative,gamemode=!spectator,distance=..1.85,limit=1] at @s anchored eyes positioned ^ ^ ^ anchored feet facing entity @e[type=minecraft:husk,tag=mt_tide,tag=mt_biting,distance=..5,limit=1] eyes run function mttide:combat/ray0
tag @s remove mt_biting
