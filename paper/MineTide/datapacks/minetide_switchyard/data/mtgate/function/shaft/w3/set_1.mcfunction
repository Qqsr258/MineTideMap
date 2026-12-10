execute if score #w3 mt.gate matches 1 run return 0
execute if score #e3 mt.gate matches 1 run function mtgate:shaft/e3/interlock_close
scoreboard players set #w3 mt.gate 1
scoreboard players add #open_mask mt.gate 16
function mtgate:shaft/w3/open
execute positioned 56.5 79 84.0 run playsound minecraft:block.iron_trapdoor.open block @a[distance=..16] ~ ~ ~ 0.7 0.75
scoreboard players operation #pair3 mtg.beat = #clock mtg.sys
scoreboard players add #pair3 mtg.rev 1
scoreboard players add #gate_epoch mt.gate 1
return 1
