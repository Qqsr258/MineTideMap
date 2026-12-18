execute if score #cryolab_g3 mt.gate matches 1 run return 0
execute if score #cryolab_g2 mt.gate matches 1 run function mtgate:maps/cryolab/ctrl/g2/interlock_close
scoreboard players set #cryolab_g3 mt.gate 1
scoreboard players add #open_mask mt.gate 8
function mtgate:maps/cryolab/ctrl/g3/open
execute positioned 99.5 73.0 37.0 run playsound minecraft:block.iron_trapdoor.open block @a[distance=..20] ~ ~ ~ 0.75 0.75
scoreboard players operation #cryolab_g3 mtg.beat = #clock mtg.sys
scoreboard players add #cryolab_g3 mtg.rev 1
scoreboard players add #gate_epoch mt.gate 1
return 1
