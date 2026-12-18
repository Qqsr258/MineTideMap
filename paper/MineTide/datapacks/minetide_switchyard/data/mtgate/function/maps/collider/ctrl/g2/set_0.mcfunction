execute unless score #collider_g2 mt.gate matches 1 run return 0
scoreboard players set #collider_g2 mt.gate 0
scoreboard players remove #open_mask mt.gate 4
function mtgate:maps/collider/ctrl/g2/crush
function mtgate:maps/collider/ctrl/g2/closed
execute positioned 87.0 71.0 95.5 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..20] ~ ~ ~ 0.75 0.75
scoreboard players operation #collider_g2 mtg.beat = #clock mtg.sys
scoreboard players add #collider_g2 mtg.rev 1
scoreboard players add #gate_epoch mt.gate 1
return 1
