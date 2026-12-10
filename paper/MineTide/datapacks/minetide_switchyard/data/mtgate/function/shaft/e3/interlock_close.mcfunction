scoreboard players set #e3 mt.gate 0
scoreboard players remove #open_mask mt.gate 32
function mtgate:shaft/e3/crush
function mtgate:shaft/e3/closed
execute positioned 71.5 79 84.0 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.7 0.75
