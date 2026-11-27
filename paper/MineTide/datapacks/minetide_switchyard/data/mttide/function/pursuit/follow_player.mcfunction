execute if score @s mt.lost matches 1 if score @s mt.wait matches 1..98 if score #knock mt.ai matches 0 if score @s mt.retry_mask = #mask mt.field unless score @s mt.retry_slot = #scan_slot mt.squad if data storage mttide:work runner{OnGround:1b} run return run function mttide:pursuit/rest
tag @a[tag=mt_chased,distance=0..] add mt_goal
execute if entity @a[tag=mt_goal,distance=0..] run function mttide:pursuit/player_choice
execute if score #route mt.ai matches 1.. run return run function mttide:pursuit/pursue
tag @a[tag=mt_goal] remove mt_goal
execute if score #src mt.field matches 0.. unless score @s mt.wait matches 99.. run return run function mttide:pursuit/hold
function mttide:lock/release
data remove storage mttide:field_work pending
function mttide:pursuit/exit_first
