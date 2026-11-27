scoreboard players set @s mt.phase 3
tag @s add mt_lock_eb
scoreboard players set @s mt.level 0
execute if score #eb mt.gate matches 1 run scoreboard players set @s mt.level 1
execute if score #eb mt.gate matches 1 run return run function mttide:leg/eb1/f
function mttide:leg/eb0/f
