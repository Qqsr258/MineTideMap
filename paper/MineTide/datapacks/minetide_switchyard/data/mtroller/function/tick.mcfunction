execute if score #active mt.maps matches 3 run return run function mtroller:maps/fungus/tick
execute if score #build mt.maps matches 1..3 run return 0
execute if score #active mt.maps matches 2 run return run function mtroller:maps/shaft/tick
return run function mtroller:maps/classic/tick
