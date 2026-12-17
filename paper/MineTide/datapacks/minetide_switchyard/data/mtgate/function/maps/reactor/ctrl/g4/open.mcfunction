fill 38 73 62 42 73 66 minecraft:air
execute in minecraft:overworld positioned 40.5 73.5 64.5 run playsound minecraft:block.copper_trapdoor.open block @a[distance=..34] ~ ~ ~ 1.0 0.85
execute in minecraft:overworld run particle minecraft:campfire_cosy_smoke 40.5 73.5 64.5 1.6 0.3 1.6 0.03 24 force
setblock 44 75 61 minecraft:waxed_copper_bulb[lit=true,powered=false]
setblock 46 75 71 minecraft:waxed_copper_bulb[lit=true,powered=false]
