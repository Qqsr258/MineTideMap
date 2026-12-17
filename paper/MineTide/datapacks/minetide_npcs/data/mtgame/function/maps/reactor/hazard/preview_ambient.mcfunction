scoreboard players add #preview mt.reactor 1
execute if score #preview mt.reactor matches 40.. run scoreboard players set #preview mt.reactor 0
execute if score #preview mt.reactor matches 0 in minecraft:overworld run particle minecraft:campfire_cosy_smoke 63.5 70.5 63.5 9 1.2 9 0.02 22 force
execute if score #preview mt.reactor matches 0 in minecraft:overworld run particle minecraft:campfire_cosy_smoke 76.5 69.2 48.5 0.35 1.5 0.35 0.03 5 force
execute if score #preview mt.reactor matches 0 in minecraft:overworld run particle minecraft:campfire_cosy_smoke 51.5 69.2 79.5 0.35 1.5 0.35 0.03 5 force
