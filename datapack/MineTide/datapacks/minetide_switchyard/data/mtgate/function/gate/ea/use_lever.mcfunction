execute unless dimension minecraft:overworld run return 0
execute if score #ea mt.gate matches 1 run return run function mtgate:gate/ea/select_0_lever
execute if score #ea mt.gate matches 0 run return run function mtgate:gate/ea/select_1_lever
