execute if score #phase mtg.match = #phase mtg.match unless score #phase mtg.match matches 1 as @a[scores={mtr.hand=1..}] run function mtroller:hand/cancel
execute if score #phase mtg.match = #phase mtg.match unless score #phase mtg.match matches 1 run return 0
scoreboard players add #pulse mt.roll 1
execute if score #pulse mt.roll matches 20.. run function mtroller:service
execute if score #installed mt.roll matches 1 if score #dirty mt.roll matches 1 if loaded 54 78 68 run function mtroller:sync
execute if score #installed mt.roll matches 1 if score #left mt.roll matches 1.. run function mtroller:advance
execute as @a[scores={mtr.hand=1..}] at @s run function mtroller:hand/tick
scoreboard players add #clock mt.roll 1
