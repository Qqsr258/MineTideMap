scoreboard players set #delay mt.wave 15
execute if score #west mt.wave < #west_max mt.wave if loaded 65 78 60 if block 65 78 61 minecraft:end_gateway positioned 65.5 78 60.5 run function mttide:spawn/dual_west
execute if score #east mt.wave < #east_max mt.wave if loaded 66 78 60 if block 65 78 61 minecraft:end_gateway positioned 66.5 78 60.5 run function mttide:spawn/dual_east
