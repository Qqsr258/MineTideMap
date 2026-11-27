execute if entity @a[tag=mt_path_goal,distance=..0.25,limit=1] run return 1
execute positioned ^ ^ ^0.25 unless function mttide:range/stance run return 0
execute positioned ^ ^ ^0.25 run return run function mttide:range/line
