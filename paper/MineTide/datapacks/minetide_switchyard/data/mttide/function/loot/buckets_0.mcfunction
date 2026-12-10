execute if score #loot mt.vec matches 1..2000 run return run function mttide:loot/iron_ingot
execute if score #loot mt.vec matches 2001..4000 run return run function mttide:loot/iron_pair
execute if score #loot mt.vec matches 4001..6000 run return run function mttide:loot/gold_ingot
execute if score #loot mt.vec matches 6001..8000 run return run function mttide:loot/diamond
return 0
