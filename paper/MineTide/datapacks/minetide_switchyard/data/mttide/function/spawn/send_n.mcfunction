execute if score #port1 mt.wave < #batch mt.wave positioned 10.5 78 60.5 run function mttide:spawn/emit_n1
execute if score #port2 mt.wave < #batch mt.wave positioned 10.5 78 47.5 run function mttide:spawn/emit_n2
execute if score #port3 mt.wave < #batch mt.wave positioned 10.5 78 34.5 run function mttide:spawn/emit_n3
execute if score #port1 mt.wave = #batch mt.wave if score #port2 mt.wave = #batch mt.wave if score #port3 mt.wave = #batch mt.wave run function mttide:spawn/next_batch
