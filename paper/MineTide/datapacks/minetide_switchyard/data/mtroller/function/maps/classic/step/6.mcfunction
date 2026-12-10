function mtroller:row/close_81
execute if block 55 82 69 minecraft:waxed_copper_bulb run setblock 55 82 69 minecraft:waxed_copper_bulb[lit=false,powered=false]
execute positioned 57.5 80 71.5 run playsound minecraft:block.piston.extend block @a[distance=..16] ~ ~ ~ 0.75 0.8
