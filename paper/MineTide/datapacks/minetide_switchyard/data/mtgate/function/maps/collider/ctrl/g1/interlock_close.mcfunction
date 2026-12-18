scoreboard players set #collider_g1 mt.gate 0
scoreboard players remove #open_mask mt.gate 2
function mtgate:maps/collider/ctrl/g1/crush
function mtgate:maps/collider/ctrl/g1/closed
execute positioned 87.0 71.0 32.5 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..20] ~ ~ ~ 0.75 0.75
