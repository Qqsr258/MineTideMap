$execute positioned $(x) $(y) $(z) unless function mttide:field/surface run return 0
execute if score #flat mt.field matches 1 if score #grounded mt.field matches -1..3 if score #sy mt.field = #ny mt.field unless function mttide:field/cardinal_sweep run return 0
execute unless function mttide:field/may_move run return 0
scoreboard players operation @s mt.x = #nx mt.field
scoreboard players operation @s mt.y = #ny mt.field
scoreboard players operation @s mt.z = #nz mt.field
scoreboard players operation @s mt.x *= #1000 mt.field
scoreboard players operation @s mt.y *= #1000 mt.field
scoreboard players operation @s mt.z *= #1000 mt.field
scoreboard players add @s mt.x 500
scoreboard players add @s mt.z 500
$execute facing $(x).5 $(y) $(z).5 run rotate @s ~ 0
return run function mttide:field/drive
