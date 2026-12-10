execute if score #w1 mt.gate matches 1 run return 0
scoreboard players set #w1 mt.gate 1
scoreboard players add #open_mask mt.gate 1
function mtgate:shaft/w1/open
execute positioned 41.0 79 90.5 run playsound minecraft:block.iron_trapdoor.open block @a[distance=..16] ~ ~ ~ 0.7 0.75
scoreboard players operation #w1 mtg.beat = #clock mtg.sys
scoreboard players add #w1 mtg.rev 1
scoreboard players add #gate_epoch mt.gate 1
return 1
