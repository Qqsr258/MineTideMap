execute if score #e4 mt.gate matches 1 run return 0
scoreboard players set #e4 mt.gate 1
scoreboard players add #open_mask mt.gate 128
function mtgate:shaft/e4/open
execute positioned 83.5 79 72.0 run playsound minecraft:block.iron_trapdoor.open block @a[distance=..16] ~ ~ ~ 0.7 0.75
scoreboard players operation #e4 mtg.beat = #clock mtg.sys
scoreboard players add #e4 mtg.rev 1
scoreboard players add #gate_epoch mt.gate 1
return 1
