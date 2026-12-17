execute if score #active mt.maps matches 2 run return run function mtgate:maps/shaft/status/show
execute if score #active mt.maps matches 3 run return run function mtgate:maps/reactor/status/show
execute if score #active mt.maps matches 4 run return run function mtgate:maps/cryolab/status/show
execute if score #active mt.maps matches 5 run return run function mtgate:maps/collider/status/show
return run function mtgate:maps/classic/status/show
