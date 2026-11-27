data modify storage mttide:range visited set value {}
scoreboard players set #cell mt.range 0
scoreboard players set #left mt.range 8000000
execute at @a[tag=mt_path_goal,limit=1] unless function mttide:range/stance run return 0
execute unless function mttide:range/stance run return 0
execute if entity @a[tag=mt_path_goal,distance=8..,limit=1] facing entity @a[tag=mt_path_goal,limit=1] feet run return run function mttide:range/line
return run function mttide:range/node
