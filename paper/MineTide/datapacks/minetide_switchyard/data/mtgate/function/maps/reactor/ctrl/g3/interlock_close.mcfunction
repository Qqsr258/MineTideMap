scoreboard players set #reactor_g3 mt.gate 0
scoreboard players remove #open_mask mt.gate 8
function mtgate:maps/reactor/ctrl/g3/crush
function mtgate:maps/reactor/ctrl/g3/closed
execute positioned 99.0 77.0 100.5 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..20] ~ ~ ~ 0.75 0.75
