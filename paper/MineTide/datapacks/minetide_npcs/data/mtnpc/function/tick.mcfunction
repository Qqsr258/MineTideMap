execute if score #build mt.maps matches 1..3 run return 0
execute if score #active mt.maps matches 3 run return run function mtnpc:maps/fungus/tick
execute if score #active mt.maps matches 2 run return run function mtnpc:maps/shaft/tick
return run function mtnpc:maps/classic/tick
