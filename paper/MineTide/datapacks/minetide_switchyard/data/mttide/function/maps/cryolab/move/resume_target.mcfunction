execute if entity @s[tag=mt_navigating] run return 1
execute if predicate mttide:chicken_rider run function mttide:mob/dismount
scoreboard players operation #saved_y mt.vec = @s mt.y
function mttide:move/target
execute unless score @s mt.y = #saved_y mt.vec run scoreboard players set @s mt.stall 0
