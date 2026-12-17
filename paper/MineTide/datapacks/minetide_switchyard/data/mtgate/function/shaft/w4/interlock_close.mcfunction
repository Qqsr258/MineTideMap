scoreboard players set #w4 mt.gate 0
scoreboard players remove #open_mask mt.gate 64
function mtgate:shaft/w4/crush
function mtgate:shaft/w4/closed
execute positioned 44.5 79 72.0 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.7 0.75
