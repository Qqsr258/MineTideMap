tag @s add mt_navigating
scoreboard players set @s mt.leg 99
scoreboard players operation @s mt.node = @e[tag=mt_goal,distance=0..,limit=1] mt.node
execute store result storage mttide:work nav.node int 1 run scoreboard players get @e[tag=mt_goal,distance=0..,limit=1] mt.i
function mttide:nav/previous with storage mttide:work nav
tag @e[tag=mt_goal,distance=0..,limit=1] remove mt_goal
scoreboard players set @s mt.mode 0
scoreboard players set @s mt.target 0
scoreboard players set @s mt.stall 0
function mttide:pursuit/march
