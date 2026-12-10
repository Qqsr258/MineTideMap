execute as @a[scores={mt.map=1..}] at @s run function mtmaps:ui/dispatch
scoreboard players add #pulse mt.maps 1
execute if score #pulse mt.maps matches 20.. in minecraft:overworld if loaded 50 144 24 run function mtmaps:ui/maintain
