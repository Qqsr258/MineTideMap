scoreboard players remove #left mt.range 1414214
scoreboard players remove #cell mt.range 1023
execute store result score #ok mt.range run function mttide:range/node
scoreboard players add #cell mt.range 1023
scoreboard players add #left mt.range 1414214
return run scoreboard players get #ok mt.range
