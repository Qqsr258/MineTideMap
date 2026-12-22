execute unless dimension mtarena:classic run return 0
execute unless function mtgate:gate/nb/valid run return 0
execute if score #nb mt.gate matches 0 run function mtgate:gate/nb/apply_0
execute if score #nb mt.gate matches 1 run function mtgate:gate/nb/apply_1
scoreboard players set #nb mtg.sys 1
