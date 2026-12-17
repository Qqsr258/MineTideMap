scoreboard players set #open_mask mt.gate 0
scoreboard players add #gate_epoch mt.gate 1
scoreboard players set #reactor_g0 mt.gate 0
scoreboard players set #reactor_g0 mtg.rev 0
execute if loaded 33 74 22 run function mtgate:maps/reactor/ctrl/g0/closed
scoreboard players set #reactor_g1 mt.gate 1
scoreboard players set #reactor_g1 mtg.rev 0
scoreboard players add #open_mask mt.gate 2
execute if loaded 27 75 27 run function mtgate:maps/reactor/ctrl/g1/open
scoreboard players set #reactor_g2 mt.gate 0
scoreboard players set #reactor_g2 mtg.rev 0
execute if loaded 91 74 102 run function mtgate:maps/reactor/ctrl/g2/closed
scoreboard players set #reactor_g3 mt.gate 1
scoreboard players set #reactor_g3 mtg.rev 0
scoreboard players add #open_mask mt.gate 8
execute if loaded 97 75 100 run function mtgate:maps/reactor/ctrl/g3/open
scoreboard players set #reactor_g4 mt.gate 0
scoreboard players set #reactor_g4 mtg.rev 0
execute if loaded 53 73 49 run function mtgate:maps/reactor/ctrl/g4/closed
scoreboard players set #reactor_g5 mt.gate 1
scoreboard players set #reactor_g5 mtg.rev 0
scoreboard players add #open_mask mt.gate 32
execute if loaded 70 73 73 run function mtgate:maps/reactor/ctrl/g5/open
