scoreboard players set #dirty mt.roll 2
scoreboard players set #passable mt.roll 0
execute unless function mtroller:site/intact run return 0
execute if score #left mt.roll matches 1..112 run function mtroller:row/open_78
execute unless score #left mt.roll matches 1..112 run function mtroller:row/restore_78
execute if score #left mt.roll matches 3..110 run function mtroller:row/open_79
execute unless score #left mt.roll matches 3..110 run function mtroller:row/restore_79
execute if score #left mt.roll matches 5..108 run function mtroller:row/open_80
execute unless score #left mt.roll matches 5..108 run function mtroller:row/restore_80
execute if score #left mt.roll matches 7..106 run function mtroller:row/open_81
execute unless score #left mt.roll matches 7..106 run function mtroller:row/restore_81
execute if score #left mt.roll matches 7..106 run setblock 55 82 69 minecraft:waxed_copper_bulb[lit=true,powered=false]
execute unless score #left mt.roll matches 7..106 run setblock 55 82 69 minecraft:waxed_copper_bulb[lit=false,powered=false]
execute if score #left mt.roll matches 27..106 run setblock 56 82 70 minecraft:waxed_copper_bulb[lit=true,powered=false]
execute unless score #left mt.roll matches 27..106 run setblock 56 82 70 minecraft:waxed_copper_bulb[lit=false,powered=false]
execute if score #left mt.roll matches 47..106 run setblock 57 82 71 minecraft:waxed_copper_bulb[lit=true,powered=false]
execute unless score #left mt.roll matches 47..106 run setblock 57 82 71 minecraft:waxed_copper_bulb[lit=false,powered=false]
execute if score #left mt.roll matches 67..106 run setblock 58 82 72 minecraft:waxed_copper_bulb[lit=true,powered=false]
execute unless score #left mt.roll matches 67..106 run setblock 58 82 72 minecraft:waxed_copper_bulb[lit=false,powered=false]
execute if score #left mt.roll matches 87..106 run setblock 59 82 73 minecraft:waxed_copper_bulb[lit=true,powered=false]
execute unless score #left mt.roll matches 87..106 run setblock 59 82 73 minecraft:waxed_copper_bulb[lit=false,powered=false]
scoreboard players set #passable mt.roll 0
execute if score #left mt.roll matches 7..110 run scoreboard players set #passable mt.roll 1
scoreboard players set #dirty mt.roll 0
return 1
