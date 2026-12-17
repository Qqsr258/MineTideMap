execute if score #reactor_g5 mt.gate matches 1 run return 0
execute if score #reactor_g4 mt.gate matches 1 run function mtgate:maps/reactor/ctrl/g4/interlock_close
scoreboard players set #reactor_g5 mt.gate 1
scoreboard players add #open_mask mt.gate 32
function mtgate:maps/reactor/ctrl/g5/open
execute positioned 87.5 73.5 63.5 run playsound minecraft:block.iron_trapdoor.open block @a[distance=..20] ~ ~ ~ 0.75 0.75
scoreboard players operation #reactor_g5 mtg.beat = #clock mtg.sys
scoreboard players add #reactor_g5 mtg.rev 1
scoreboard players add #gate_epoch mt.gate 1
return 1
