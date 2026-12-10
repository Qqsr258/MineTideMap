execute if score #e1 mt.gate matches 1 run return 0
scoreboard players set #e1 mt.gate 1
scoreboard players add #open_mask mt.gate 2
function mtgate:shaft/e1/open
execute positioned 87.0 79 93.5 run playsound minecraft:block.iron_trapdoor.open block @a[distance=..16] ~ ~ ~ 0.7 0.75
scoreboard players operation #e1 mtg.beat = #clock mtg.sys
scoreboard players add #e1 mtg.rev 1
scoreboard players add #gate_epoch mt.gate 1
return 1
