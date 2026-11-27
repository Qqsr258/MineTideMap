scoreboard players set #delay mt.wave 8
execute if score #source mt.wave matches 0 if loaded 10 78 47 if block 10 78 47 #mttide:sight if block 10 79 47 #mttide:sight unless block 10 77 47 #mttide:sight positioned 10.5 78 47.5 run function mttide:spawn/emit_merged_n
execute if score #source mt.wave matches 1 if loaded 81 78 118 if block 81 78 118 #mttide:sight if block 81 79 118 #mttide:sight unless block 81 77 118 #mttide:sight positioned 81.5 78 118.5 run function mttide:spawn/emit_merged_e
