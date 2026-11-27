execute unless score @s mt.fepoch = #epoch mt.field run return run function mttide:field/remember_goal
scoreboard players operation #dest mt.field = @s mt.fregion
execute if score #dest mt.field matches ..-1 run return 0
scoreboard players operation #gx mt.field = @s mt.fgx
scoreboard players operation #gy mt.field = @s mt.fgy
scoreboard players operation #gz mt.field = @s mt.fgz
data modify storage mttide:field_work goalpos set from entity @s Pos
