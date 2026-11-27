$execute unless entity @a[tag=mt_path_goal,distance=..$(radius),limit=1] run return 0
scoreboard players set #prior mt.range -1
$execute if data storage mttide:range visited.c$(key) store result score #prior mt.range run data get storage mttide:range visited.c$(key)
execute if score #prior mt.range >= #left mt.range run return 0
$execute store result storage mttide:range visited.c$(key) int 1 run scoreboard players get #left mt.range
execute facing entity @a[tag=mt_path_goal,limit=1] feet if function mttide:range/line run return 1
execute unless score #left mt.range matches 1000000.. run return 0
return run function mttide:range/budgets
