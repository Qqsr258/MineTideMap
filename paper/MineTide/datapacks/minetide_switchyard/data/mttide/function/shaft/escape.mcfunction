execute positioned 47.5 86 49.5 if entity @s[distance=..0.65] run return run function mttide:shaft/join_upper
execute store result storage mttide:shaft escape.x int 1 run data get entity @s Pos[0]
execute store result storage mttide:shaft escape.y int 1 run data get entity @s Pos[1]
execute store result storage mttide:shaft escape.z int 1 run data get entity @s Pos[2]
function mttide:shaft/escape_read with storage mttide:shaft escape
