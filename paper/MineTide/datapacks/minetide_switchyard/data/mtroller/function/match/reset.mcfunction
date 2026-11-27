execute as @a[scores={mtr.hand=1..}] run function mtroller:hand/cancel
scoreboard players reset * mtr.hand
scoreboard players reset * mtr.side
scoreboard players reset * mtr.beat
scoreboard players set #left mt.roll 0
scoreboard players set #remaining mt.roll 0
scoreboard players set #passable mt.roll 0
scoreboard players set #clock mt.roll 0
scoreboard players set #dirty mt.roll 1
scoreboard players set #pulse mt.roll 19
execute unless loaded 54 78 68 run return 0
execute unless score #installed mt.roll matches 1 run function mtroller:site/claim
execute if score #installed mt.roll matches 1 run function mtroller:sync
