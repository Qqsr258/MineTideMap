execute if score #build mt.maps matches 1..3 run return 0
execute in minecraft:overworld positioned 0 64 0 run function mttide:world/tick
execute in minecraft:overworld positioned 0 64 0 run function mttide:hud/tick
