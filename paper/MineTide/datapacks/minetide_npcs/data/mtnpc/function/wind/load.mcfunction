execute if score #active mt.maps matches 4 run return run function mtnpc:maps/reactor/wind/load
execute if score #active mt.maps matches 5 run return run function mtnpc:maps/cryolab/wind/load
execute if score #active mt.maps matches 6 run return run function mtnpc:maps/collider/wind/load
data remove storage mtach:gate distant
scoreboard players set #wind_far mtg.sys 0
execute if score #active mt.maps matches 2 run return run function mtnpc:maps/shaft/wind/load
return run function mtnpc:maps/classic/wind/load
