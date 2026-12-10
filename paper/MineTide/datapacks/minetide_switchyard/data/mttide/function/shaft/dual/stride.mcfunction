execute as @e[tag=mt.walk1] at @s run tp @s ~0.1666666667 ~ ~0 -90 0
execute as @e[tag=mt.walk2] at @s run tp @s ~-0.1666666667 ~ ~0 90 0
execute as @e[tag=mt.walk3] at @s run tp @s ~0 ~ ~0.1666666667 0 0
execute as @e[tag=mt.walk4] at @s run tp @s ~0 ~ ~-0.1666666667 180 0
execute as @e[tag=mt.walk,scores={mt.dcode=5}] at @s run function mttide:smooth/slope
scoreboard players remove @e[tag=mt.walk] mt.dleft 1
execute as @e[tag=mt.walk,scores={mt.dleft=..0}] at @s run function mttide:shaft/dual/advance
