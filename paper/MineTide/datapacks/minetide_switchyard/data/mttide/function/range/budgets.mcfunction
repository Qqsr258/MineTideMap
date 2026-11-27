scoreboard players operation #after mt.range = #left mt.range
scoreboard players remove #after mt.range 1000000
data modify storage mttide:range budgets.b1000000 set value 0d
execute if score #after mt.range matches 1.. store result storage mttide:range budgets.b1000000 double 0.000001 run scoreboard players get #after mt.range
scoreboard players operation #after mt.range = #left mt.range
scoreboard players remove #after mt.range 1414214
data modify storage mttide:range budgets.b1414214 set value 0d
execute if score #after mt.range matches 1.. store result storage mttide:range budgets.b1414214 double 0.000001 run scoreboard players get #after mt.range
scoreboard players operation #after mt.range = #left mt.range
scoreboard players remove #after mt.range 2236068
data modify storage mttide:range budgets.b2236068 set value 0d
execute if score #after mt.range matches 1.. store result storage mttide:range budgets.b2236068 double 0.000001 run scoreboard players get #after mt.range
scoreboard players operation #after mt.range = #left mt.range
scoreboard players remove #after mt.range 3162278
data modify storage mttide:range budgets.b3162278 set value 0d
execute if score #after mt.range matches 1.. store result storage mttide:range budgets.b3162278 double 0.000001 run scoreboard players get #after mt.range
return run function mttide:range/expand with storage mttide:range budgets
