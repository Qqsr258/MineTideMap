execute if score #port1 mt.wave < #batch mt.wave positioned 68.5 78 118.5 run function mttide:spawn/emit_e1
execute if score #port2 mt.wave < #batch mt.wave positioned 81.5 78 118.5 run function mttide:spawn/emit_e2
execute if score #port3 mt.wave < #batch mt.wave positioned 94.5 78 118.5 run function mttide:spawn/emit_e3
execute if score #port1 mt.wave = #batch mt.wave if score #port2 mt.wave = #batch mt.wave if score #port3 mt.wave = #batch mt.wave run function mttide:spawn/next_batch
