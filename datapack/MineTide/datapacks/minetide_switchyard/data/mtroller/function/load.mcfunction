scoreboard objectives add mt.roll dummy
scoreboard objectives add mtr.hand dummy
scoreboard objectives add mtr.side dummy
scoreboard objectives add mtr.beat dummy
execute unless score #left mt.roll matches 0..112 run scoreboard players set #left mt.roll 0
scoreboard players add #remaining mt.roll 0
scoreboard players add #installed mt.roll 0
scoreboard players add #clock mt.roll 2
execute as @a[scores={mtr.hand=1..}] run function mtroller:hand/cancel
scoreboard players set #passable mt.roll 0
scoreboard players set #dirty mt.roll 1
scoreboard players set #pulse mt.roll 19
