execute unless dimension minecraft:overworld run return 0
execute if score #na mt.gate matches 1 run return run function mtgate:gate/na/select_0_lever
execute if score #na mt.gate matches 0 run return run function mtgate:gate/na/select_1_lever
