execute store result score #sample mt.dmiss run data get storage mttide:dual loc.y
scoreboard players remove #sample mt.dmiss 1
execute store result storage mttide:dual loc.y int 1 run scoreboard players get #sample mt.dmiss
function mttide:shaft/dual/flow_upper with storage mttide:dual loc
