execute unless score #active mt.maps matches 2 run return 0
execute if score #build mt.maps matches 1..3 run return 0
execute unless score #phase mtg.match matches 1 in minecraft:overworld if entity @e[tag=mtguard.guard,tag=mtguard.active,limit=1] run function mtguard:reset
execute as @a[scores={mtguard.left=1..}] run function mtguard:rejoin
scoreboard players add #pulse mtguard.work 1
execute if score #pulse mtguard.work matches 20.. in minecraft:overworld run function mtguard:ensure
