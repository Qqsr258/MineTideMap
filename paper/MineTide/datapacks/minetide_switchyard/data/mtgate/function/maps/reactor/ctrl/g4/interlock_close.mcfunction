scoreboard players set #reactor_g4 mt.gate 0
scoreboard players remove #open_mask mt.gate 16
function mtgate:maps/reactor/ctrl/g4/crush
function mtgate:maps/reactor/ctrl/g4/closed
execute positioned 40.5 73.5 64.5 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..20] ~ ~ ~ 0.75 0.75
