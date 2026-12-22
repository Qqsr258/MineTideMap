scoreboard players operation @s mtg.round = #round mtg.match
tag @s add mtg.watching_round
execute if score #active mt.maps matches 3 run return run function mtgame:maps/fungus/lobby/view
execute if score #active mt.maps matches 2 run return run function mtgame:maps/shaft/lobby/view
execute if score #active mt.maps matches 1 run return run function mtgame:maps/classic/lobby/view
execute if score #active mt.maps matches 4 run return run function mtgame:maps/reactor/lobby/view
execute if score #active mt.maps matches 5 run return run function mtgame:maps/cryolab/lobby/view
execute if score #active mt.maps matches 6 run return run function mtgame:maps/collider/lobby/view
