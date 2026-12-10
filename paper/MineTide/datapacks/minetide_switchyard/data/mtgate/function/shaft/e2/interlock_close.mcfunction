scoreboard players set #e2 mt.gate 0
scoreboard players remove #open_mask mt.gate 8
function mtgate:shaft/e2/crush
function mtgate:shaft/e2/closed
execute positioned 73.5 79 102.0 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.7 0.75
