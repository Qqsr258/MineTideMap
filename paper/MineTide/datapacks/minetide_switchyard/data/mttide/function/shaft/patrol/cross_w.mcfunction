scoreboard players set @s mt.danchor 5
execute if score #w3 mt.gate matches 1 if score #e2 mt.gate matches 1 run return run function mttide:shaft/patrol/select_12
execute if score #w2 mt.gate matches 1 if score #e3 mt.gate matches 1 run return run function mttide:shaft/patrol/select_11
execute if score #e2 mt.gate matches 1 run return run function mttide:shaft/patrol/select_10
execute if score #w2 mt.gate matches 1 run return run function mttide:shaft/patrol/select_9
return run function mttide:shaft/patrol/select_8
