execute if score #loot mt.vec matches 1..1800 run return run function mttide:loot/iron_pair
execute if score #loot mt.vec matches 1801..3600 run return run function mttide:loot/stack {item:"iron_ingot",count:3}
execute if score #loot mt.vec matches 3601..4800 run return run function mttide:loot/gold_ingot
execute if score #loot mt.vec matches 4801..6000 run return run function mttide:loot/stack {item:"gold_ingot",count:2}
execute if score #loot mt.vec matches 6001..8600 run return run function mttide:loot/diamond
return 0
