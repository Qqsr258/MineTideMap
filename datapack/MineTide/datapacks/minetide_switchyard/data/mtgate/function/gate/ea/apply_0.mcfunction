execute unless dimension minecraft:overworld run return 0
fill 76 78 106 76 80 108 minecraft:waxed_copper_grate replace #mtgate:air
fill 61 78 86 61 81 90 minecraft:waxed_copper_grate replace #mtgate:air
fill 80 78 100 82 80 100 minecraft:air replace minecraft:waxed_copper_grate
fill 94 78 85 94 82 91 minecraft:air replace minecraft:waxed_copper_grate
execute unless block 81 81 100 minecraft:waxed_copper_bulb[lit=true,powered=false] run setblock 81 81 100 minecraft:waxed_copper_bulb[lit=true,powered=false]
execute unless block 94 83 88 minecraft:waxed_copper_bulb[lit=true,powered=false] run setblock 94 83 88 minecraft:waxed_copper_bulb[lit=true,powered=false]
execute unless block 76 81 107 minecraft:waxed_copper_bulb[lit=false,powered=false] run setblock 76 81 107 minecraft:waxed_copper_bulb[lit=false,powered=false]
execute unless block 61 82 88 minecraft:waxed_copper_bulb[lit=false,powered=false] run setblock 61 82 88 minecraft:waxed_copper_bulb[lit=false,powered=false]
