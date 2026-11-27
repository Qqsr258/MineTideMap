function mttide:field/goal
scoreboard players operation @s mt.fepoch = #epoch mt.field
scoreboard players operation @s mt.fregion = #dest mt.field
execute if score #dest mt.field matches ..-1 run return 0
scoreboard players operation @s mt.fgx = #gx mt.field
scoreboard players operation @s mt.fgy = #gy mt.field
scoreboard players operation @s mt.fgz = #gz mt.field
