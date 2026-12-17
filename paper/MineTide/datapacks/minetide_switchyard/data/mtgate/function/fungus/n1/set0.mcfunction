execute if score #fn1 mt.gate matches 0 run return 0
function mtgate:fungus/n1/crush
scoreboard players set #fn1 mt.gate 0
function mtgate:fungus/n1/paint0
execute positioned 59 78 22 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..18] ~ ~ ~ 0.8 0.75
