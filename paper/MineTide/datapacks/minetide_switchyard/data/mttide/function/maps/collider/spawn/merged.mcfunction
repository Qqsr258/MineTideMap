scoreboard players set #delay mt.wave 8
execute if score #west mt.wave < #west_max mt.wave if loaded 30 69 63 positioned 30.5 69 63.5 run function mttide:spawn/dual_west
execute if score #east mt.wave < #east_max mt.wave if loaded 97 69 64 positioned 97.5 69 64.5 run function mttide:spawn/dual_east
