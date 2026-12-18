execute if score #active mt.maps matches 4 run return run function mtgame:maps/reactor/containers/load
execute if score #active mt.maps matches 5 run return run function mtgame:maps/cryolab/containers/load
execute if score #active mt.maps matches 6 run return run function mtgame:maps/collider/containers/load
execute if score #active mt.maps matches 3 run return 0
execute if score #active mt.maps matches 2 run return run function mtgame:maps/shaft/containers/load
return run function mtgame:maps/classic/containers/load
