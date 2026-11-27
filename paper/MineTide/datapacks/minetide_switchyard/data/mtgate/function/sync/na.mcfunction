execute unless dimension minecraft:overworld run return 0
execute unless function mtgate:gate/na/valid run return 0
execute if score #na mt.gate matches 0 run function mtgate:gate/na/apply_0
execute if score #na mt.gate matches 1 run function mtgate:gate/na/apply_1
scoreboard players set #na mtg.sys 1
