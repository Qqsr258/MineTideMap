execute if score #reactor_g0 mt.gate matches 1 run return 0
execute if score #reactor_g1 mt.gate matches 1 run function mtgate:maps/reactor/ctrl/g1/interlock_close
scoreboard players set #reactor_g0 mt.gate 1
scoreboard players add #open_mask mt.gate 1
function mtgate:maps/reactor/ctrl/g0/open
execute positioned 35.0 74.5 24.0 run playsound minecraft:block.iron_trapdoor.open block @a[distance=..20] ~ ~ ~ 0.75 0.75
scoreboard players operation #reactor_g0 mtg.beat = #clock mtg.sys
scoreboard players add #reactor_g0 mtg.rev 1
scoreboard players add #gate_epoch mt.gate 1
return 1
