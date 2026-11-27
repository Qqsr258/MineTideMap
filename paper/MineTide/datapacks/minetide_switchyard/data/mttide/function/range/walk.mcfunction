data modify storage mttide:range origin set from entity @s Pos
data modify storage mttide:range query.x set from storage mttide:range origin[0]
data modify storage mttide:range query.y set from storage mttide:range origin[1]
data modify storage mttide:range query.z set from storage mttide:range origin[2]
execute store result storage mttide:range query.pid int 1 run scoreboard players get @a[tag=mt_path_goal,limit=1] mt.pid
return run function mttide:range/cached with storage mttide:range query
