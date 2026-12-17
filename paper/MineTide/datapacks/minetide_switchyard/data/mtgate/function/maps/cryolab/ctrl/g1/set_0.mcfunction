execute unless score #cryolab_g1 mt.gate matches 1 run return 0
scoreboard players set #cryolab_g1 mt.gate 0
scoreboard players remove #open_mask mt.gate 2
function mtgate:maps/cryolab/ctrl/g1/crush
function mtgate:maps/cryolab/ctrl/g1/closed
execute positioned 28.5 73.0 91.0 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..20] ~ ~ ~ 0.75 0.75
scoreboard players operation #cryolab_g1 mtg.beat = #clock mtg.sys
scoreboard players add #cryolab_g1 mtg.rev 1
scoreboard players add #gate_epoch mt.gate 1
return 1
