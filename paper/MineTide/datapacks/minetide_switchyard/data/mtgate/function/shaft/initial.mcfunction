scoreboard players reset #link mt.gate
scoreboard players set #dual_schema mt.gate 1
scoreboard players set #open_mask mt.gate 0
scoreboard players add #gate_epoch mt.gate 1
scoreboard players set #w1 mt.gate 0
scoreboard players set #e1 mt.gate 0
scoreboard players set #w2 mt.gate 0
scoreboard players set #e2 mt.gate 0
scoreboard players set #w3 mt.gate 0
scoreboard players set #e3 mt.gate 0
scoreboard players set #w4 mt.gate 0
scoreboard players set #e4 mt.gate 0
scoreboard players set #w1 mtg.rev 0
scoreboard players set #e1 mtg.rev 0
scoreboard players set #pair2 mtg.rev 0
scoreboard players set #pair3 mtg.rev 0
scoreboard players set #w4 mtg.rev 0
scoreboard players set #e4 mtg.rev 0
execute if loaded 39 78 90 if loaded 42 81 90 run function mtgate:shaft/w1/closed
execute if loaded 85 78 93 if loaded 88 81 93 run function mtgate:shaft/e1/closed
execute if loaded 54 78 100 if loaded 54 81 103 run function mtgate:shaft/w2/closed
execute if loaded 73 78 100 if loaded 73 81 103 run function mtgate:shaft/e2/closed
execute if loaded 56 78 82 if loaded 56 81 85 run function mtgate:shaft/w3/closed
execute if loaded 71 78 82 if loaded 71 81 85 run function mtgate:shaft/e3/closed
execute if loaded 44 78 70 if loaded 44 81 73 run function mtgate:shaft/w4/closed
execute if loaded 83 78 70 if loaded 83 81 73 run function mtgate:shaft/e4/closed
