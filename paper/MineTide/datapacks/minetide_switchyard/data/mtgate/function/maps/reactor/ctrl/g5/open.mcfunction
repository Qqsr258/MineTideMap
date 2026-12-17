fill 70 73 73 74 73 78 minecraft:air
execute in minecraft:overworld positioned 72.5 73.5 76.0 run playsound minecraft:block.copper_trapdoor.open block @a[distance=..34] ~ ~ ~ 1.0 0.85
execute in minecraft:overworld run particle minecraft:campfire_cosy_smoke 72.5 73.5 76.0 1.6 0.3 2.0 0.03 24 force
setblock 75 75 81 minecraft:waxed_copper_bulb[lit=true,powered=false]
setblock 57 75 81 minecraft:waxed_copper_bulb[lit=true,powered=false]
