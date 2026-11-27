execute unless dimension minecraft:overworld run return 0
fill 28 78 46 28 80 48 minecraft:waxed_copper_grate replace #mtgate:air
fill 37 78 34 43 82 34 minecraft:waxed_copper_grate replace #mtgate:air
fill 20 78 52 22 80 52 minecraft:air replace minecraft:waxed_copper_grate
fill 38 78 67 42 81 67 minecraft:air replace minecraft:waxed_copper_grate
execute unless block 28 81 47 minecraft:waxed_copper_bulb[lit=false,powered=false] run setblock 28 81 47 minecraft:waxed_copper_bulb[lit=false,powered=false]
execute unless block 40 83 34 minecraft:waxed_copper_bulb[lit=false,powered=false] run setblock 40 83 34 minecraft:waxed_copper_bulb[lit=false,powered=false]
execute unless block 21 81 52 minecraft:waxed_copper_bulb[lit=true,powered=false] run setblock 21 81 52 minecraft:waxed_copper_bulb[lit=true,powered=false]
execute unless block 40 82 67 minecraft:waxed_copper_bulb[lit=true,powered=false] run setblock 40 82 67 minecraft:waxed_copper_bulb[lit=true,powered=false]
