scoreboard players set #w3 mt.gate 0
scoreboard players remove #open_mask mt.gate 16
function mtgate:shaft/w3/crush
function mtgate:shaft/w3/closed
execute positioned 56.5 79 84.0 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.7 0.75
