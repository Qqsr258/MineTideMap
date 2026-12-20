data remove storage mtach:gate roller
execute if function mtach:player/ensure_round run function mtach:gate/roller_begin
scoreboard players set #remaining mt.roll 0
scoreboard players set #left mt.roll 6
scoreboard players set #passable mt.roll 0
setblock 55 82 69 minecraft:waxed_copper_bulb[lit=false,powered=false]
setblock 56 82 70 minecraft:waxed_copper_bulb[lit=false,powered=false]
setblock 57 82 71 minecraft:waxed_copper_bulb[lit=false,powered=false]
setblock 58 82 72 minecraft:waxed_copper_bulb[lit=false,powered=false]
setblock 59 82 73 minecraft:waxed_copper_bulb[lit=false,powered=false]
function mtroller:step/6
execute if entity @s[type=player] run function mtach:journal/switch
return 1
