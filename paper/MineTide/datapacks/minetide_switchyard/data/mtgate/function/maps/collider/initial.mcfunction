scoreboard players set #open_mask mt.gate 0
scoreboard players add #gate_epoch mt.gate 1
scoreboard players set #collider_g0 mt.gate 1
scoreboard players set #collider_g0 mtg.rev 0
scoreboard players add #open_mask mt.gate 1
execute if loaded 39 69 32 run function mtgate:maps/collider/ctrl/g0/open
scoreboard players set #collider_g1 mt.gate 0
scoreboard players set #collider_g1 mtg.rev 0
execute if loaded 85 69 32 run function mtgate:maps/collider/ctrl/g1/closed
scoreboard players set #collider_g2 mt.gate 1
scoreboard players set #collider_g2 mtg.rev 0
scoreboard players add #open_mask mt.gate 4
execute if loaded 85 69 95 run function mtgate:maps/collider/ctrl/g2/open
scoreboard players set #collider_g3 mt.gate 0
scoreboard players set #collider_g3 mtg.rev 0
execute if loaded 39 69 95 run function mtgate:maps/collider/ctrl/g3/closed
