data remove storage mtach:gate distant
scoreboard players set #wind_far mtg.sys 0
execute if score #active mt.maps matches 2 run return run function mtnpc:maps/shaft/wind/load
return run function mtnpc:maps/classic/wind/load
