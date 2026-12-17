execute if score #fa2 mt.gate matches 0 run return 0
function mtgate:fungus/a2/crush
scoreboard players set #fa2 mt.gate 0
function mtgate:fungus/a2/paint0
execute positioned 104 78 80 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..18] ~ ~ ~ 0.8 0.75
