scoreboard players set #route mt.ai 0
function mttide:field/source
execute if score #src mt.field matches ..-1 run return 0
scoreboard players set #near mt.field 0
scoreboard players set #tagged mt.field 1
scoreboard players set #last_player mt.field -1
execute as @e[tag=mt_tide,tag=mt_goal,distance=0..,limit=1] at @s run function mttide:field/shared_goal
execute if score #dest mt.field matches ..-1 run return 0
execute if entity @e[tag=mt_tide,tag=mt_goal,distance=..1.35,limit=1] run scoreboard players set #near mt.field 1
execute if score #boxed mt.field matches 1 unless entity @e[tag=mt_tide,tag=mt_goal,distance=..2,limit=1] run return 0
return run function mttide:field/plan
