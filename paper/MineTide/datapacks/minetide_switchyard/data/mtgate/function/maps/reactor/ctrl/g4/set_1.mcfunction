execute if score #reactor_g4 mt.gate matches 1 run return 0
execute if score #reactor_g5 mt.gate matches 1 run function mtgate:maps/reactor/ctrl/g5/interlock_close
scoreboard players set #reactor_g4 mt.gate 1
scoreboard players add #open_mask mt.gate 16
function mtgate:maps/reactor/ctrl/g4/open
execute positioned 40.5 73.5 64.5 run playsound minecraft:block.iron_trapdoor.open block @a[distance=..20] ~ ~ ~ 0.75 0.75
scoreboard players operation #reactor_g4 mtg.beat = #clock mtg.sys
scoreboard players add #reactor_g4 mtg.rev 1
scoreboard players add #gate_epoch mt.gate 1
return 1
