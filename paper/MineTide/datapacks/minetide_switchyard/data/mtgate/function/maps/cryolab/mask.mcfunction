scoreboard players set #open_mask mt.gate 0
execute if score #cryolab_g0 mt.gate matches 1 run scoreboard players add #open_mask mt.gate 1
execute if score #cryolab_g1 mt.gate matches 1 run scoreboard players add #open_mask mt.gate 2
execute if score #cryolab_g2 mt.gate matches 1 run scoreboard players add #open_mask mt.gate 4
execute if score #cryolab_g3 mt.gate matches 1 run scoreboard players add #open_mask mt.gate 8
