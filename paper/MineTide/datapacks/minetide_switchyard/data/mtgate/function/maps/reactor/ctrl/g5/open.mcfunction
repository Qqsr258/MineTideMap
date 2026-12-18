fill 85 73 61 89 73 65 minecraft:air
execute in minecraft:overworld positioned 87.5 73.5 63.5 run playsound minecraft:block.copper_trapdoor.open block @a[distance=..34] ~ ~ ~ 1.0 0.85
execute in minecraft:overworld run particle minecraft:campfire_cosy_smoke 87.5 73.5 63.5 1.6 0.3 1.6 0.03 24 force
setblock 83 75 66 minecraft:waxed_copper_bulb[lit=true,powered=false]
setblock 81 75 56 minecraft:waxed_copper_bulb[lit=true,powered=false]
