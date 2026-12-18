execute if score #active mt.maps matches 4 run return run function mtgame:maps/reactor/match/draw
execute if score #active mt.maps matches 5 run return run function mtgame:maps/cryolab/match/draw
execute if score #active mt.maps matches 6 run return run function mtgame:maps/collider/match/draw
execute if score #active mt.maps matches 2 run return run function mtgame:maps/shaft/match/draw
return run function mtgame:maps/classic/match/draw
