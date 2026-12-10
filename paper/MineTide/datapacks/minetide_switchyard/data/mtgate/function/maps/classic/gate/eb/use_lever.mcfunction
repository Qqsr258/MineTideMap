execute unless dimension minecraft:overworld run return 0
execute if score #eb mt.gate matches 1 run return run function mtgate:gate/eb/select_0_lever
execute if score #eb mt.gate matches 0 run return run function mtgate:gate/eb/select_1_lever
