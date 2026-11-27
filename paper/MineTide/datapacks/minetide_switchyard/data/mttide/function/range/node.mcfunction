execute store result storage mttide:range node.radius double 0.000001 run scoreboard players get #left mt.range
execute store result storage mttide:range node.key int 1 run scoreboard players get #cell mt.range
return run function mttide:range/visit with storage mttide:range node
