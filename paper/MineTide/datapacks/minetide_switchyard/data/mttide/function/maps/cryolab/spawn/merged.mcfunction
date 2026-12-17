scoreboard players set #delay mt.wave 8
execute if score #west mt.wave < #west_max mt.wave if loaded 63 71 20 positioned 63.5 71 20.5 run function mttide:spawn/dual_west
execute if score #east mt.wave < #east_max mt.wave if loaded 64 71 107 positioned 64.5 71 107.5 run function mttide:spawn/dual_east
