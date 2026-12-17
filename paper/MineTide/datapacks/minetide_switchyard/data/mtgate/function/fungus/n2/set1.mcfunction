execute if score #fn2 mt.gate matches 1 run return 0
scoreboard players set #fn2 mt.gate 1
function mtgate:fungus/n2/paint1
execute positioned 101 78 22 run playsound minecraft:block.iron_trapdoor.open block @a[distance=..18] ~ ~ ~ 0.8 0.75
