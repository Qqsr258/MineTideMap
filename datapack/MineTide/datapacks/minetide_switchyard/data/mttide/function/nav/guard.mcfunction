execute if score @s mt.guard matches 0 unless score #na mt.gate matches 0 run return run function mttide:nav/retreat
execute if score @s mt.guard matches 1 unless score #na mt.gate matches 1 run return run function mttide:nav/retreat
execute if score @s mt.guard matches 2 unless score #nb mt.gate matches 0 run return run function mttide:nav/retreat
execute if score @s mt.guard matches 3 unless score #nb mt.gate matches 1 run return run function mttide:nav/retreat
execute if score @s mt.guard matches 4 unless score #ea mt.gate matches 0 run return run function mttide:nav/retreat
execute if score @s mt.guard matches 5 unless score #ea mt.gate matches 1 run return run function mttide:nav/retreat
execute if score @s mt.guard matches 6 unless score #eb mt.gate matches 0 run return run function mttide:nav/retreat
execute if score @s mt.guard matches 7 unless score #eb mt.gate matches 1 run return run function mttide:nav/retreat
