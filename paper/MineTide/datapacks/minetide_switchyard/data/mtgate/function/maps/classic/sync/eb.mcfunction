execute unless dimension minecraft:overworld run return 0
execute unless function mtgate:gate/eb/valid run return 0
execute if score #eb mt.gate matches 0 run function mtgate:gate/eb/apply_0
execute if score #eb mt.gate matches 1 run function mtgate:gate/eb/apply_1
scoreboard players set #eb mtg.sys 1
