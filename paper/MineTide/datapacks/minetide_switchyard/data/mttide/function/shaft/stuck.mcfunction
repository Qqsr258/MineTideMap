scoreboard players add @s mt.sfail 1
function mttide:field/stop_horizontal
execute if score @s mt.sfail matches 60.. if score @s mt.track matches 0..1 run return run function mttide:shaft/to_upper
execute if score @s mt.sfail matches 100.. run function mttide:mob/stranded
