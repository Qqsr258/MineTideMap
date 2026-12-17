fill 91 74 102 94 74 105 minecraft:air
execute in minecraft:overworld positioned 93.0 74.5 104.0 run playsound minecraft:block.copper_trapdoor.open block @a[distance=..34] ~ ~ ~ 1.0 0.85
execute in minecraft:overworld run particle minecraft:campfire_cosy_smoke 93.0 74.5 104.0 1.2 0.3 1.2 0.03 24 force
setblock 95 76 106 minecraft:waxed_copper_bulb[lit=true,powered=false]
setblock 95 71 105 minecraft:waxed_copper_bulb[lit=true,powered=false]
