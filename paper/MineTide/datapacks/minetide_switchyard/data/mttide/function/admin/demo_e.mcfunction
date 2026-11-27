execute if score #phase mtg.match = #phase mtg.match unless score #phase mtg.match matches 1 run return 0
execute if score #active mt.wave matches 1 run return 0
scoreboard players set #demo mt.wave 1
scoreboard players set #source mt.wave 1
execute in minecraft:overworld positioned 0 64 0 run function mttide:world/start
