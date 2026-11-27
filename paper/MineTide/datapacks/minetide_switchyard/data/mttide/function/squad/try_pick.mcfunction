execute unless entity @a[tag=mt_path_pick,limit=1] run return 0
tag @a[tag=mt_path_pick,sort=nearest,limit=1] add mt_path_goal
tag @a[tag=mt_path_goal] remove mt_path_pick
execute if function mttide:range/check run return run function mttide:squad/picked
tag @a[tag=mt_path_goal] remove mt_path_goal
return run function mttide:squad/try_pick
