execute unless dimension minecraft:overworld run return 0
fill 73 78 83 73 80 85 minecraft:waxed_copper_grate replace #mtgate:air
fill 67 78 80 69 80 80 minecraft:air replace minecraft:waxed_copper_grate
execute unless block 68 81 80 minecraft:waxed_copper_bulb[lit=true,powered=false] run setblock 68 81 80 minecraft:waxed_copper_bulb[lit=true,powered=false]
execute unless block 73 81 84 minecraft:waxed_copper_bulb[lit=false,powered=false] run setblock 73 81 84 minecraft:waxed_copper_bulb[lit=false,powered=false]
