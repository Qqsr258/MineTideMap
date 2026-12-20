function mtach:gate/clear_counts
execute if data storage mtach:gate roller.owner run function mtach:journal/roller_start with storage mtach:gate roller
scoreboard players operation #gate_side mtg.sys = #roller_side mtg.sys
execute if block 55 80 69 #mtgate:air positioned 55.0 80.0 69.0 run function mtroller:crush
execute if block 56 80 70 #mtgate:air positioned 56.0 80.0 70.0 run function mtroller:crush
execute if block 57 80 71 #mtgate:air positioned 57.0 80.0 71.0 run function mtroller:crush
execute if block 58 80 72 #mtgate:air positioned 58.0 80.0 72.0 run function mtroller:crush
execute if block 59 80 73 #mtgate:air positioned 59.0 80.0 73.0 run function mtroller:crush
execute if block 54 80 69 #mtgate:air positioned 54.0 80.0 69.0 run function mtroller:crush
execute if block 55 80 70 #mtgate:air positioned 55.0 80.0 70.0 run function mtroller:crush
execute if block 56 80 71 #mtgate:air positioned 56.0 80.0 71.0 run function mtroller:crush
execute if block 57 80 72 #mtgate:air positioned 57.0 80.0 72.0 run function mtroller:crush
execute if block 58 80 73 #mtgate:air positioned 58.0 80.0 73.0 run function mtroller:crush
execute if block 59 80 74 #mtgate:air positioned 59.0 80.0 74.0 run function mtroller:crush
function mtroller:row/restore_80
execute if data storage mtach:gate roller.owner run function mtach:gate/roller_row
execute as @a[tag=mtj.operator] run function mtach:journal/closed
tag @a[tag=mtj.operator] remove mtj.operator
