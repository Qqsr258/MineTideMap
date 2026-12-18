execute if score #active mt.maps matches 4 run return run function mtnpc:maps/reactor/screen/refresh
execute if score #active mt.maps matches 5 run return run function mtnpc:maps/cryolab/screen/refresh
execute if score #active mt.maps matches 6 run return run function mtnpc:maps/collider/screen/refresh
execute if score #active mt.maps matches 3 run return 0
execute if score #active mt.maps matches 2 run return run function mtnpc:maps/shaft/screen/refresh
return run function mtnpc:maps/classic/screen/refresh
