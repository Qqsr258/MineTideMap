execute if score @s mt.track matches 3 if score @s mt.esc matches 1 run return run function mttide:shaft/escape
execute if score @s mt.track matches 3 run return run function mttide:shaft/join_upper
scoreboard players add @s mt.i 1
function mttide:shaft/read_point
