scoreboard players remove #left mt.range 3162278
scoreboard players remove #cell mt.range 3073
execute store result score #ok mt.range run function mttide:range/node
scoreboard players add #cell mt.range 3073
scoreboard players add #left mt.range 3162278
return run scoreboard players get #ok mt.range
