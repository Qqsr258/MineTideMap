scoreboard players remove #left mt.range 1000000
scoreboard players remove #cell mt.range 32
execute store result score #ok mt.range run function mttide:range/node
scoreboard players add #cell mt.range 32
scoreboard players add #left mt.range 1000000
return run scoreboard players get #ok mt.range
