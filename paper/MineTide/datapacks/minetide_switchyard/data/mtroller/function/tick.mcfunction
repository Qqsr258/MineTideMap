execute if score #active mt.maps matches 4 run return run function mtroller:maps/reactor/tick
execute if score #active mt.maps matches 5 run return run function mtroller:maps/cryolab/tick
execute if score #active mt.maps matches 6 run return run function mtroller:maps/collider/tick
execute if score #active mt.maps matches 3 run return run function mtroller:maps/fungus/tick
execute if score #build mt.maps matches 1..6 run return 0
execute if score #active mt.maps matches 2 run return run function mtroller:maps/shaft/tick
return run function mtroller:maps/classic/tick
