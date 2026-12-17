execute if score #fb2 mt.gate matches 0 run return 0
function mtgate:fungus/b2/crush
scoreboard players set #fb2 mt.gate 0
function mtgate:fungus/b2/paint0
execute positioned 99 78 46 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..18] ~ ~ ~ 0.8 0.75
