execute if score #flat mt.field matches 1 if score #grounded mt.field matches -1..3 run return 0
data modify storage mttide:field_work way.dir set value 4
execute unless function mttide:field/may_move run return 0
execute store result score @s mt.x run data get storage mttide:field_work goalpos[0] 1000
execute store result score @s mt.y run data get storage mttide:field_work goalpos[1] 1000
execute store result score @s mt.z run data get storage mttide:field_work goalpos[2] 1000
execute if score #tagged mt.field matches 1 facing entity @e[tag=mt_goal,distance=0..,limit=1] feet run rotate @s ~ 0
return run function mttide:field/drive
