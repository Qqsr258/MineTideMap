scoreboard players set #open_mask mt.gate 0
execute if score #reactor_g0 mt.gate matches 1 run scoreboard players add #open_mask mt.gate 1
execute if score #reactor_g1 mt.gate matches 1 run scoreboard players add #open_mask mt.gate 2
execute if score #reactor_g2 mt.gate matches 1 run scoreboard players add #open_mask mt.gate 4
execute if score #reactor_g3 mt.gate matches 1 run scoreboard players add #open_mask mt.gate 8
execute if score #reactor_g4 mt.gate matches 1 run scoreboard players add #open_mask mt.gate 16
execute if score #reactor_g5 mt.gate matches 1 run scoreboard players add #open_mask mt.gate 32
