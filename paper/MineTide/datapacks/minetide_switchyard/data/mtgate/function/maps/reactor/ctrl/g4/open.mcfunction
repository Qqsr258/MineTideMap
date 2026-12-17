fill 53 73 49 57 73 54 minecraft:air
execute in minecraft:overworld positioned 55.5 73.5 52.0 run playsound minecraft:block.copper_trapdoor.open block @a[distance=..34] ~ ~ ~ 1.0 0.85
execute in minecraft:overworld run particle minecraft:campfire_cosy_smoke 55.5 73.5 52.0 1.6 0.3 2.0 0.03 24 force
setblock 52 75 46 minecraft:waxed_copper_bulb[lit=true,powered=false]
setblock 70 75 46 minecraft:waxed_copper_bulb[lit=true,powered=false]
