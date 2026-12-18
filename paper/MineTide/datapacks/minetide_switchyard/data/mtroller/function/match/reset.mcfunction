execute if score #active mt.maps matches 4 run return run function mtroller:maps/reactor/match/reset
execute if score #active mt.maps matches 5 run return run function mtroller:maps/cryolab/match/reset
execute if score #active mt.maps matches 6 run return run function mtroller:maps/collider/match/reset
data remove storage mtach:gate roller
execute if score #active mt.maps matches 2 run return run function mtroller:maps/shaft/match/reset
return run function mtroller:maps/classic/match/reset
