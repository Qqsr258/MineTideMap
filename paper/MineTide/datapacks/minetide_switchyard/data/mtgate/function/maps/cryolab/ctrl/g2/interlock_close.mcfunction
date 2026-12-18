scoreboard players set #cryolab_g2 mt.gate 0
scoreboard players remove #open_mask mt.gate 4
function mtgate:maps/cryolab/ctrl/g2/crush
function mtgate:maps/cryolab/ctrl/g2/closed
execute positioned 99.5 73.0 91.0 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..20] ~ ~ ~ 0.75 0.75
