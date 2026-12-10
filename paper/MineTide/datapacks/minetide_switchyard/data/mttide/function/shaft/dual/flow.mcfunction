data modify storage mttide:dual pos set from entity @s Pos
execute store result storage mttide:dual loc.x int 1 run data get storage mttide:dual pos[0]
execute store result storage mttide:dual loc.y int 1 run data get storage mttide:dual pos[1]
execute store result storage mttide:dual loc.z int 1 run data get storage mttide:dual pos[2]
execute store result storage mttide:dual loc.anchor int 1 run scoreboard players get @s mt.danchor
function mttide:shaft/dual/flow_cell with storage mttide:dual loc
