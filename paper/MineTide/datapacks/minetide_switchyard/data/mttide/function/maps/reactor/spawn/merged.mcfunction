scoreboard players set #delay mt.wave 8
execute if score #west mt.wave < #west_max mt.wave if loaded 30 69 97 positioned 30.5 69 97.5 run function mttide:spawn/dual_west
execute if score #east mt.wave < #east_max mt.wave if loaded 96 69 31 positioned 96.5 69 31.5 run function mttide:spawn/dual_east
