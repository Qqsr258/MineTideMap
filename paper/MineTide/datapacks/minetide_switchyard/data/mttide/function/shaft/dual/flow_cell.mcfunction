$execute unless data storage mttide:dual_flow grid.p$(x)_$(z).y$(y) run return run function mttide:shaft/dual/missing_row
$execute store result score @s mt.dcode run data get storage mttide:dual_flow grid.p$(x)_$(z).y$(y)[$(anchor)]
execute if score @s mt.dcode matches 0 run return run function mttide:smooth/anchor with storage mttide:dual loc
execute if score @s mt.dcode matches ..-1 run return run function mttide:shaft/dual/miss
execute store result storage mttide:dual loc.dir int 1 run scoreboard players get @s mt.dcode
function mttide:shaft/dual/direction with storage mttide:dual loc
