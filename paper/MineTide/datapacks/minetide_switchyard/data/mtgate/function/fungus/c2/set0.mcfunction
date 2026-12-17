execute if score #fc2 mt.gate matches 0 run return 0
function mtgate:fungus/c2/crush
scoreboard players set #fc2 mt.gate 0
function mtgate:fungus/c2/paint0
execute positioned 120 78 113 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..18] ~ ~ ~ 0.8 0.75
