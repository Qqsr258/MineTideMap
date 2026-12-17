execute unless score #collider_g0 mt.gate matches 1 run return 0
scoreboard players set #collider_g0 mt.gate 0
scoreboard players remove #open_mask mt.gate 1
function mtgate:maps/collider/ctrl/g0/crush
function mtgate:maps/collider/ctrl/g0/closed
execute positioned 41.0 71.0 32.5 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..20] ~ ~ ~ 0.75 0.75
scoreboard players operation #collider_g0 mtg.beat = #clock mtg.sys
scoreboard players add #collider_g0 mtg.rev 1
scoreboard players add #gate_epoch mt.gate 1
return 1
