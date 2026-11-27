execute unless dimension minecraft:overworld run return 0
execute unless function mtgate:gate/ea/valid run return 0
execute if score #ea mt.gate matches 0 run function mtgate:gate/ea/apply_0
execute if score #ea mt.gate matches 1 run function mtgate:gate/ea/apply_1
scoreboard players set #ea mtg.sys 1
