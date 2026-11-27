execute if score @s mt.phase matches 1 if score @s mt.from matches 0 run return run function mttide:route/n/a
execute if score @s mt.phase matches 2 if score @s mt.from matches 0 run return run function mttide:route/n/b
execute if score @s mt.phase matches 3 if score @s mt.from matches 0 run return run function mttide:route/n/hub
execute if score @s mt.phase matches 4 if score @s mt.from matches 0 run return run function mttide:route/n/receive_b
execute if score @s mt.phase matches 5 if score @s mt.from matches 0 run return run function mttide:route/n/receive_a
execute if score @s mt.phase matches 6 if score @s mt.from matches 0 run return run function mttide:route/n/exit
execute if score @s mt.phase matches 1 if score @s mt.from matches 1 run return run function mttide:route/e/a
execute if score @s mt.phase matches 2 if score @s mt.from matches 1 run return run function mttide:route/e/b
execute if score @s mt.phase matches 3 if score @s mt.from matches 1 run return run function mttide:route/e/hub
execute if score @s mt.phase matches 4 if score @s mt.from matches 1 run return run function mttide:route/e/receive_b
execute if score @s mt.phase matches 5 if score @s mt.from matches 1 run return run function mttide:route/e/receive_a
execute if score @s mt.phase matches 6 if score @s mt.from matches 1 run return run function mttide:route/e/exit
execute if score @s mt.phase matches 7 run return run function mttide:mob/arrive
function mttide:mob/stranded
