scoreboard players set #w2 mt.gate 0
scoreboard players remove #open_mask mt.gate 4
function mtgate:shaft/w2/crush
function mtgate:shaft/w2/closed
execute positioned 54.5 79 102.0 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.7 0.75
