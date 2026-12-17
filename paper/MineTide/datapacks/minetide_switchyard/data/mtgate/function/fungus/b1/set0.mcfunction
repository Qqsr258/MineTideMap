execute if score #fb1 mt.gate matches 0 run return 0
function mtgate:fungus/b1/crush
scoreboard players set #fb1 mt.gate 0
function mtgate:fungus/b1/paint0
execute positioned 61 78 46 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..18] ~ ~ ~ 0.8 0.75
