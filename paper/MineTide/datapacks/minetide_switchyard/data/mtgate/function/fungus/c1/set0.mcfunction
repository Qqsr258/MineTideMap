execute if score #fc1 mt.gate matches 0 run return 0
function mtgate:fungus/c1/crush
scoreboard players set #fc1 mt.gate 0
function mtgate:fungus/c1/paint0
execute positioned 40 78 113 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..18] ~ ~ ~ 0.8 0.75
