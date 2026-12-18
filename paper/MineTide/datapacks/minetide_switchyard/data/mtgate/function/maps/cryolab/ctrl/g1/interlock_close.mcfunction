scoreboard players set #cryolab_g1 mt.gate 0
scoreboard players remove #open_mask mt.gate 2
function mtgate:maps/cryolab/ctrl/g1/crush
function mtgate:maps/cryolab/ctrl/g1/closed
execute positioned 28.5 73.0 91.0 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..20] ~ ~ ~ 0.75 0.75
