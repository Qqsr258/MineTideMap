execute if score #cryolab_g1 mt.gate matches 1 run return 0
execute if score #cryolab_g0 mt.gate matches 1 run function mtgate:maps/cryolab/ctrl/g0/interlock_close
scoreboard players set #cryolab_g1 mt.gate 1
scoreboard players add #open_mask mt.gate 2
function mtgate:maps/cryolab/ctrl/g1/open
execute positioned 28.5 73.0 91.0 run playsound minecraft:block.iron_trapdoor.open block @a[distance=..20] ~ ~ ~ 0.75 0.75
scoreboard players operation #cryolab_g1 mtg.beat = #clock mtg.sys
scoreboard players add #cryolab_g1 mtg.rev 1
scoreboard players add #gate_epoch mt.gate 1
return 1
