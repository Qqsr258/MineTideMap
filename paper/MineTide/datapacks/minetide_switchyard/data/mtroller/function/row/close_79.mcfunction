function mtach:gate/clear_counts
execute if data storage mtach:gate roller.owner run function mtach:journal/roller_start with storage mtach:gate roller
scoreboard players operation #gate_side mtg.sys = #roller_side mtg.sys
execute if block 55 79 69 #mtgate:air positioned 55.0 79.0 69.0 run function mtroller:crush
execute if block 56 79 70 #mtgate:air positioned 56.0 79.0 70.0 run function mtroller:crush
execute if block 57 79 71 #mtgate:air positioned 57.0 79.0 71.0 run function mtroller:crush
execute if block 58 79 72 #mtgate:air positioned 58.0 79.0 72.0 run function mtroller:crush
execute if block 59 79 73 #mtgate:air positioned 59.0 79.0 73.0 run function mtroller:crush
execute if block 54 79 69 #mtgate:air positioned 54.0 79.0 69.0 run function mtroller:crush
execute if block 55 79 70 #mtgate:air positioned 55.0 79.0 70.0 run function mtroller:crush
execute if block 56 79 71 #mtgate:air positioned 56.0 79.0 71.0 run function mtroller:crush
execute if block 57 79 72 #mtgate:air positioned 57.0 79.0 72.0 run function mtroller:crush
execute if block 58 79 73 #mtgate:air positioned 58.0 79.0 73.0 run function mtroller:crush
execute if block 59 79 74 #mtgate:air positioned 59.0 79.0 74.0 run function mtroller:crush
function mtroller:row/restore_79
execute if data storage mtach:gate roller.owner run function mtach:gate/roller_row
execute as @a[tag=mtj.operator] run function mtach:journal/closed
tag @a[tag=mtj.operator] remove mtj.operator
