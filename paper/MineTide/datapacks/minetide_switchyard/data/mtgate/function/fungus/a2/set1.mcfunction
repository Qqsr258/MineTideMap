execute if score #fa2 mt.gate matches 1 run return 0
scoreboard players set #fa2 mt.gate 1
function mtgate:fungus/a2/paint1
execute positioned 104 78 80 run playsound minecraft:block.iron_trapdoor.open block @a[distance=..18] ~ ~ ~ 0.8 0.75
