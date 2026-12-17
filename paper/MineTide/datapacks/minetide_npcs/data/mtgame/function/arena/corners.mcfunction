scoreboard players set #apply_edits mtg.match 1
execute if score #active mt.maps matches 2 run return run function mtgame:maps/shaft/arena/corners
execute if score #active mt.maps matches 3 run return run function mtgame:maps/reactor/arena/corners
execute if score #active mt.maps matches 4 run return run function mtgame:maps/cryolab/arena/corners
execute if score #active mt.maps matches 5 run return run function mtgame:maps/collider/arena/corners
return run function mtgame:maps/classic/arena/corners
