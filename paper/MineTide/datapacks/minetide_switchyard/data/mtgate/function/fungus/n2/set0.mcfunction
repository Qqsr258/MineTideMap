execute if score #fn2 mt.gate matches 0 run return 0
function mtgate:fungus/n2/crush
scoreboard players set #fn2 mt.gate 0
function mtgate:fungus/n2/paint0
execute positioned 101 78 22 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..18] ~ ~ ~ 0.8 0.75
