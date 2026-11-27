tag @s add mt_lock_nb
scoreboard players set @s mt.recv 0
execute if score #nb mt.gate matches 1 run scoreboard players set @s mt.recv 1
execute if score @s mt.level matches 1 if score @s mt.recv matches 1 run return run function mttide:route/e/receive_b
scoreboard players set @s mt.phase 4
execute if score @s mt.leg matches 12 if score @s mt.len matches 49 if score @s mt.recv matches 0 run return run function mttide:route/e/receive_b
execute if score @s mt.leg matches 12 if score @s mt.len matches 49 run return run function mttide:leg/link/f
execute if score @s mt.level matches 1 run return run function mttide:leg/lower_n_to_upper/r
execute if score @s mt.recv matches 0 run return run function mttide:leg/lower_ne/r
function mttide:leg/lower_e_to_upper/f
