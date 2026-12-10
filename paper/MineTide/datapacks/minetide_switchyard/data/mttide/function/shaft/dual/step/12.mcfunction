data modify storage mttide:smooth target set from storage mttide:dual loc
data modify storage mttide:smooth target.offset set value "~0 ~-1 ~-1"
scoreboard players set @s mt.dmiss 0
function mttide:smooth/assign
