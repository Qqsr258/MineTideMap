scoreboard players set @s mt.cool 100
scoreboard players set @s mt.miss 0
execute if entity @e[tag=mt_goal,tag=mt_navigating,distance=0..,limit=1,scores={mt.node=0..,mt.i=0..}] unless score @e[tag=mt_goal,distance=0..,limit=1] mt.mode matches 1.. run return run function mttide:pursuit/adopt_lane
tag @e[tag=mt_goal,distance=0..,limit=1] remove mt_goal
function mttide:pursuit/probe_exit
execute if score #route mt.ai matches 1.. run return run function mttide:pursuit/exit_step
function mttide:pursuit/must_lock
