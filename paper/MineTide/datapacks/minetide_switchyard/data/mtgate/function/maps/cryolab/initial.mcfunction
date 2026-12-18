scoreboard players set #open_mask mt.gate 0
scoreboard players add #gate_epoch mt.gate 1
scoreboard players set #cryolab_g0 mt.gate 1
scoreboard players set #cryolab_g0 mtg.rev 0
scoreboard players add #open_mask mt.gate 1
execute if loaded 28 71 35 run function mtgate:maps/cryolab/ctrl/g0/open
scoreboard players set #cryolab_g1 mt.gate 0
scoreboard players set #cryolab_g1 mtg.rev 0
execute if loaded 28 71 89 run function mtgate:maps/cryolab/ctrl/g1/closed
scoreboard players set #cryolab_g2 mt.gate 1
scoreboard players set #cryolab_g2 mtg.rev 0
scoreboard players add #open_mask mt.gate 4
execute if loaded 99 71 89 run function mtgate:maps/cryolab/ctrl/g2/open
scoreboard players set #cryolab_g3 mt.gate 0
scoreboard players set #cryolab_g3 mtg.rev 0
execute if loaded 99 71 35 run function mtgate:maps/cryolab/ctrl/g3/closed
