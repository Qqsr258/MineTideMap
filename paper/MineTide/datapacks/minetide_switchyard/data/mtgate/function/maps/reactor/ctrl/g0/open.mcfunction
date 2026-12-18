fill 33 74 22 36 74 25 minecraft:air
execute in minecraft:overworld positioned 35.0 74.5 24.0 run playsound minecraft:block.copper_trapdoor.open block @a[distance=..34] ~ ~ ~ 1.0 0.85
execute in minecraft:overworld run particle minecraft:campfire_cosy_smoke 35.0 74.5 24.0 1.2 0.3 1.2 0.03 24 force
setblock 32 76 21 minecraft:waxed_copper_bulb[lit=true,powered=false]
setblock 32 71 22 minecraft:waxed_copper_bulb[lit=true,powered=false]
