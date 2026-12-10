execute if score #loot mt.vec matches 1..1700 run return run function mttide:loot/stack {item:"iron_ingot",count:3}
execute if score #loot mt.vec matches 1701..3400 run return run function mttide:loot/stack {item:"iron_ingot",count:4}
execute if score #loot mt.vec matches 3401..6000 run return run function mttide:loot/stack {item:"gold_ingot",count:2}
execute if score #loot mt.vec matches 6001..7450 run return run function mttide:loot/diamond
execute if score #loot mt.vec matches 7451..8900 run return run function mttide:loot/stack {item:"diamond",count:2}
return 0
