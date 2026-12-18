execute if score #active mt.maps matches 4 run return run function mtgate:maps/reactor/service
execute if score #active mt.maps matches 5 run return run function mtgate:maps/cryolab/service
execute if score #active mt.maps matches 6 run return run function mtgate:maps/collider/service
execute if score #active mt.maps matches 3 run return run function mtgate:maps/fungus/service
execute if score #active mt.maps matches 2 run return run function mtgate:maps/shaft/service
return run function mtgate:maps/classic/service
