scoreboard players set #reactor_g2 mt.gate 0
scoreboard players remove #open_mask mt.gate 4
function mtgate:maps/reactor/ctrl/g2/crush
function mtgate:maps/reactor/ctrl/g2/closed
execute positioned 93.0 74.5 104.0 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..20] ~ ~ ~ 0.75 0.75
