execute if score #loot mt.vec matches 1..1500 run return run function mttide:loot/stack {item:"iron_ingot",count:4}
execute if score #loot mt.vec matches 1501..3000 run return run function mttide:loot/stack {item:"iron_ingot",count:5}
execute if score #loot mt.vec matches 3001..6000 run return run function mttide:loot/stack {item:"gold_ingot",count:3}
execute if score #loot mt.vec matches 6001..9500 run return run function mttide:loot/stack {item:"diamond",count:2}
return 0
