function mttide:pursuit/probe_exit
execute if score #route mt.ai matches 1.. run function mttide:pursuit/exit_step
