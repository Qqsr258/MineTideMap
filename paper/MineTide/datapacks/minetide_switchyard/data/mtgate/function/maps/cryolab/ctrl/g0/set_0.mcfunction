execute unless score #cryolab_g0 mt.gate matches 1 run return 0
scoreboard players set #cryolab_g0 mt.gate 0
scoreboard players remove #open_mask mt.gate 1
function mtgate:maps/cryolab/ctrl/g0/crush
function mtgate:maps/cryolab/ctrl/g0/closed
execute positioned 28.5 73.0 37.0 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..20] ~ ~ ~ 0.75 0.75
scoreboard players operation #cryolab_g0 mtg.beat = #clock mtg.sys
scoreboard players add #cryolab_g0 mtg.rev 1
scoreboard players add #gate_epoch mt.gate 1
return 1
