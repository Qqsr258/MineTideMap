function mttide:field/stop_horizontal
scoreboard players add @s mt.blocked 1
execute if score @s mt.blocked matches 60.. run function mttide:shaft/to_upper
