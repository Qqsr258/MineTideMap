scoreboard players add #tries mt.wave 1
scoreboard players set #delay mt.wave 10
execute if score #source mt.wave matches 0 if score #mouth mt.wave matches 1 if loaded 10 78 60 if block 10 78 60 #mttide:sight if block 10 79 60 #mttide:sight unless block 10 77 60 #mttide:sight positioned 10.5 78 60.5 run function mttide:spawn/emit_n1
execute if score #source mt.wave matches 0 if score #mouth mt.wave matches 2 if loaded 10 78 47 if block 10 78 47 #mttide:sight if block 10 79 47 #mttide:sight unless block 10 77 47 #mttide:sight positioned 10.5 78 47.5 run function mttide:spawn/emit_n2
execute if score #source mt.wave matches 0 if score #mouth mt.wave matches 3 if loaded 10 78 34 if block 10 78 34 #mttide:sight if block 10 79 34 #mttide:sight unless block 10 77 34 #mttide:sight positioned 10.5 78 34.5 run function mttide:spawn/emit_n3
execute if score #source mt.wave matches 1 if score #mouth mt.wave matches 1 if loaded 68 78 118 if block 68 78 118 #mttide:sight if block 68 79 118 #mttide:sight unless block 68 77 118 #mttide:sight positioned 68.5 78 118.5 run function mttide:spawn/emit_e1
execute if score #source mt.wave matches 1 if score #mouth mt.wave matches 2 if loaded 81 78 118 if block 81 78 118 #mttide:sight if block 81 79 118 #mttide:sight unless block 81 77 118 #mttide:sight positioned 81.5 78 118.5 run function mttide:spawn/emit_e2
execute if score #source mt.wave matches 1 if score #mouth mt.wave matches 3 if loaded 94 78 118 if block 94 78 118 #mttide:sight if block 94 79 118 #mttide:sight unless block 94 77 118 #mttide:sight positioned 94.5 78 118.5 run function mttide:spawn/emit_e3
execute if score #tries mt.wave matches 8.. run scoreboard players set #pending mt.wave 0
