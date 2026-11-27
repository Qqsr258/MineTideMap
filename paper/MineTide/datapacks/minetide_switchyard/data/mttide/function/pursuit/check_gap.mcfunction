scoreboard players set @s mt.sample 0
execute store result score #gap mt.ai run function mttide:pursuit/gap
execute unless score @s mt.leader = @e[tag=mt_goal,distance=0..,limit=1] mt.runner run scoreboard players operation @s mt.gap = #gap mt.ai
scoreboard players operation @s mt.leader = @e[tag=mt_goal,distance=0..,limit=1] mt.runner
execute if score #gap mt.ai < @s mt.gap run scoreboard players set @s mt.apart 0
scoreboard players operation @s mt.gap < #gap mt.ai
