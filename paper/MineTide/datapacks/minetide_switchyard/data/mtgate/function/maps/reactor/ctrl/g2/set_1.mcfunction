execute if score #reactor_g2 mt.gate matches 1 run return 0
execute if score #reactor_g3 mt.gate matches 1 run function mtgate:maps/reactor/ctrl/g3/interlock_close
scoreboard players set #reactor_g2 mt.gate 1
scoreboard players add #open_mask mt.gate 4
function mtgate:maps/reactor/ctrl/g2/open
execute positioned 93.0 74.5 104.0 run playsound minecraft:block.iron_trapdoor.open block @a[distance=..20] ~ ~ ~ 0.75 0.75
scoreboard players operation #reactor_g2 mtg.beat = #clock mtg.sys
scoreboard players add #reactor_g2 mtg.rev 1
scoreboard players add #gate_epoch mt.gate 1
return 1
