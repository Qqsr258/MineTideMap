execute unless dimension minecraft:overworld run return 0
execute if score #nb mt.gate matches 1 run return run function mtgate:gate/nb/select_0_lever
execute if score #nb mt.gate matches 0 run return run function mtgate:gate/nb/select_1_lever
