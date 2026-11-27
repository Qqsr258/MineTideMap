scoreboard players set #native_body mt.vec 0
data modify storage mttide:work runner set from entity @s
function mttide:field/begin
function mttide:field/frame
execute if entity @a[tag=mt_goal,distance=0..] run return run function mttide:field/step_player
execute if entity @e[tag=mt_tide,tag=mt_goal,distance=0..] run return run function mttide:field/step_squad
return run function mttide:field/step_exit
