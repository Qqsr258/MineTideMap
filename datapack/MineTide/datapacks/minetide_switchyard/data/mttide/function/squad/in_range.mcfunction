tag @a[tag=mt_chased] add mt_path_goal
scoreboard players set #near mt.range 0
execute at @a[tag=mt_chased,limit=1] as @e[type=husk,tag=mt_tide,tag=mt_member,distance=..8] at @s unless score #near mt.range matches 1 if function mttide:range/check run scoreboard players set #near mt.range 1
tag @a[tag=mt_path_goal] remove mt_path_goal
return run scoreboard players get #near mt.range
