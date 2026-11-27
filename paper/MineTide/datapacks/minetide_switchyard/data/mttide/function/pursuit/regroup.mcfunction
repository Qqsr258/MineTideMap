scoreboard players set @s mt.mode 2
function mttide:pursuit/squad
execute if score #route mt.ai matches 2 run return run function mttide:pursuit/joined
execute if score #route mt.ai matches 1 run return run function mttide:pursuit/return_step
function mttide:pursuit/must_lock
