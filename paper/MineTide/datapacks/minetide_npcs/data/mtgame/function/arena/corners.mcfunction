execute if score #active mt.maps matches 4 run return run function mtgame:maps/reactor/arena/corners
execute if score #active mt.maps matches 5 run return run function mtgame:maps/cryolab/arena/corners
execute if score #active mt.maps matches 6 run return run function mtgame:maps/collider/arena/corners
execute if score #active mt.maps matches 3 run return 0
execute if score #active mt.maps matches 1 if score #classic mt.edit matches 1 run return 0
execute if score #active mt.maps matches 2 if score #shaft mt.edit matches 1 run return 0
execute if score #active mt.maps matches 2 run return run function mtgame:maps/shaft/arena/corners
return run function mtgame:maps/classic/arena/corners
