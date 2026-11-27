scoreboard players remove #left mt.roll 1
execute if score #remaining mt.roll matches 1.. run scoreboard players remove #remaining mt.roll 1
execute if score #left mt.roll matches 106 run scoreboard players set #remaining mt.roll 100
execute unless loaded 54 78 68 run scoreboard players set #dirty mt.roll 1
execute if score #dirty mt.roll matches 1.. run return run scoreboard players set #passable mt.roll 0
execute if score #left mt.roll matches 110 run scoreboard players set #passable mt.roll 1
execute if score #left mt.roll matches 6 run scoreboard players set #passable mt.roll 0
execute if score #left mt.roll matches 110 run function mtroller:step/110
execute if score #left mt.roll matches 108 run function mtroller:step/108
execute if score #left mt.roll matches 106 run function mtroller:step/106
execute if score #left mt.roll matches 86 run function mtroller:step/86
execute if score #left mt.roll matches 66 run function mtroller:step/66
execute if score #left mt.roll matches 46 run function mtroller:step/46
execute if score #left mt.roll matches 26 run function mtroller:step/26
execute if score #left mt.roll matches 6 run function mtroller:step/6
execute if score #left mt.roll matches 4 run function mtroller:step/4
execute if score #left mt.roll matches 2 run function mtroller:step/2
execute if score #left mt.roll matches 0 run function mtroller:step/0
