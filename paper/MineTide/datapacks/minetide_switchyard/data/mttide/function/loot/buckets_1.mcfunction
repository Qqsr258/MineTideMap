execute if score #loot mt.vec matches 1..1900 run return run function mttide:loot/iron_pair
execute if score #loot mt.vec matches 1901..3800 run return run function mttide:loot/stack {item:"iron_ingot",count:3}
execute if score #loot mt.vec matches 3801..6000 run return run function mttide:loot/gold_ingot
execute if score #loot mt.vec matches 6001..8300 run return run function mttide:loot/diamond
return 0
