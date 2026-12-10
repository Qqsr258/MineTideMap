scoreboard players set #open_mask mt.gate 0
execute if score #w1 mt.gate matches 1 run scoreboard players add #open_mask mt.gate 1
execute if score #e1 mt.gate matches 1 run scoreboard players add #open_mask mt.gate 2
execute if score #w2 mt.gate matches 1 run scoreboard players add #open_mask mt.gate 4
execute if score #e2 mt.gate matches 1 run scoreboard players add #open_mask mt.gate 8
execute if score #w3 mt.gate matches 1 run scoreboard players add #open_mask mt.gate 16
execute if score #e3 mt.gate matches 1 run scoreboard players add #open_mask mt.gate 32
execute if score #w4 mt.gate matches 1 run scoreboard players add #open_mask mt.gate 64
execute if score #e4 mt.gate matches 1 run scoreboard players add #open_mask mt.gate 128
