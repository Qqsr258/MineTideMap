execute if score #active mt.maps matches 4 run return run function mtgate:maps/reactor/status/n
execute if score #active mt.maps matches 5 run return run function mtgate:maps/cryolab/status/n
execute if score #active mt.maps matches 6 run return run function mtgate:maps/collider/status/n
execute if score #active mt.maps matches 2 run return run function mtgate:maps/shaft/status/n
return run function mtgate:maps/classic/status/n
