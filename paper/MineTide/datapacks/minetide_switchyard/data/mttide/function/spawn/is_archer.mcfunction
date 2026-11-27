execute unless score #trios mt.wave matches 1 run return 0
execute if score #groups mt.wave matches 4 run return run function mttide:spawn/archers_4
execute if score #groups mt.wave matches 5 run return run function mttide:spawn/archers_5
execute if score #groups mt.wave matches 6 run return run function mttide:spawn/archers_6
execute if score #groups mt.wave matches 7 run return run function mttide:spawn/archers_7
execute if score #groups mt.wave matches 8 run return run function mttide:spawn/archers_8
execute if score #groups mt.wave matches 9 run return run function mttide:spawn/archers_9
execute if score #groups mt.wave matches 10 run return run function mttide:spawn/archers_10
return 0
