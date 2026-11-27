scoreboard players set #route mt.ai 0
execute if score #exit_tried mt.ai matches 1 run return 0
scoreboard players set #exit_tried mt.ai 1
function mttide:field/step_exit
