execute if score #fc1 mt.gate matches 1 run return 0
scoreboard players set #fc1 mt.gate 1
function mtgate:fungus/c1/paint1
execute positioned 40 78 113 run playsound minecraft:block.iron_trapdoor.open block @a[distance=..18] ~ ~ ~ 0.8 0.75
