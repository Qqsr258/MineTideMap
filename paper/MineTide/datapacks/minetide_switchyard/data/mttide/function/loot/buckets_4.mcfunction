execute if score #loot mt.vec matches 1..1600 run return run function mttide:loot/stack {item:"iron_ingot",count:3}
execute if score #loot mt.vec matches 1601..3200 run return run function mttide:loot/stack {item:"iron_ingot",count:4}
execute if score #loot mt.vec matches 3201..4600 run return run function mttide:loot/stack {item:"gold_ingot",count:2}
execute if score #loot mt.vec matches 4601..6000 run return run function mttide:loot/stack {item:"gold_ingot",count:3}
execute if score #loot mt.vec matches 6001..7600 run return run function mttide:loot/diamond
execute if score #loot mt.vec matches 7601..9200 run return run function mttide:loot/stack {item:"diamond",count:2}
return 0
