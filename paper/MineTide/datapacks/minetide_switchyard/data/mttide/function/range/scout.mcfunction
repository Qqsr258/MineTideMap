execute unless score #picker mt.range matches 1.. run return 0
execute as @e[type=husk,tag=mt_member] if score @s mt.runner = #picker mt.range run function mttide:range/mark
