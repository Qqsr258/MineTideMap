execute if score #build mt.maps matches 1..16 run return 0
execute if score #active mt.maps matches 2 run return run function mtroller:maps/shaft/tick
execute if score #active mt.maps matches 3 run return run function mtroller:maps/reactor/tick
execute if score #active mt.maps matches 4 run return run function mtroller:maps/cryolab/tick
execute if score #active mt.maps matches 5 run return run function mtroller:maps/collider/tick
return run function mtroller:maps/classic/tick
