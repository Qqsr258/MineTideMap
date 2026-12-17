execute if score #fa1 mt.gate matches 0 run return 0
function mtgate:fungus/a1/crush
scoreboard players set #fa1 mt.gate 0
function mtgate:fungus/a1/paint0
execute positioned 56 78 80 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..18] ~ ~ ~ 0.8 0.75
