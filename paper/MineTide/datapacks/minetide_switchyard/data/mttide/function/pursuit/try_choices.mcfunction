scoreboard players set #route mt.ai 0
execute unless entity @e[tag=mt_pick,distance=0..,sort=nearest,limit=1] run return 0
tag @e[tag=mt_pick,distance=0..,sort=nearest,limit=1] add mt_goal
tag @e[tag=mt_goal,distance=0..,limit=1] remove mt_pick
tag @e[tag=mt_goal,distance=0..,limit=1] remove mt_possible
function mttide:field/step_squad
execute if score #route mt.ai matches 1.. run return 1
tag @e[tag=mt_goal,distance=0..,limit=1] remove mt_goal
return run function mttide:pursuit/try_choices
