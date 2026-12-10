execute unless score @s mt.wayid matches 1.. run function mttide:smooth/identify
execute store result storage mttide:smooth key.id int 1 run scoreboard players get @s mt.wayid
function mttide:smooth/save with storage mttide:smooth key
tag @s add mt.waypoint
function mttide:smooth/travel with storage mttide:smooth target
