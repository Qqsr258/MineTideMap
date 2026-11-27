execute unless dimension minecraft:overworld run return 0
fill 43 78 55 45 80 55 minecraft:waxed_copper_grate replace #mtgate:air
fill 48 78 59 48 80 61 minecraft:air replace minecraft:waxed_copper_grate
execute unless block 48 81 60 minecraft:waxed_copper_bulb[lit=true,powered=false] run setblock 48 81 60 minecraft:waxed_copper_bulb[lit=true,powered=false]
execute unless block 44 81 55 minecraft:waxed_copper_bulb[lit=false,powered=false] run setblock 44 81 55 minecraft:waxed_copper_bulb[lit=false,powered=false]
