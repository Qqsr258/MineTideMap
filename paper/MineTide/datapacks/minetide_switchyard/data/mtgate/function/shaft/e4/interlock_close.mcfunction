scoreboard players set #e4 mt.gate 0
scoreboard players remove #open_mask mt.gate 128
function mtgate:shaft/e4/crush
function mtgate:shaft/e4/closed
execute positioned 83.5 79 72.0 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.7 0.75
