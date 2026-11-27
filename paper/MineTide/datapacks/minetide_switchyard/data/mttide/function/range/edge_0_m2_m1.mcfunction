scoreboard players remove #left mt.range 2236068
scoreboard players remove #cell mt.range 2080
execute store result score #ok mt.range run function mttide:range/node
scoreboard players add #cell mt.range 2080
scoreboard players add #left mt.range 2236068
return run scoreboard players get #ok mt.range
