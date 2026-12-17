scoreboard players set #reactor_g5 mt.gate 0
scoreboard players remove #open_mask mt.gate 32
function mtgate:maps/reactor/ctrl/g5/crush
function mtgate:maps/reactor/ctrl/g5/closed
execute positioned 72.5 73.5 76.0 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..20] ~ ~ ~ 0.75 0.75
