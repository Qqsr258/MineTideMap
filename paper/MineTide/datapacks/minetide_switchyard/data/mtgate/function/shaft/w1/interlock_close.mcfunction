scoreboard players set #w1 mt.gate 0
scoreboard players remove #open_mask mt.gate 1
function mtgate:shaft/w1/crush
function mtgate:shaft/w1/closed
execute positioned 41.0 79 90.5 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.7 0.75
