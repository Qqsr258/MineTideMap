scoreboard players set @s mt.phase 3
tag @s add mt_lock_nb
scoreboard players set @s mt.level 0
execute if score #nb mt.gate matches 1 run scoreboard players set @s mt.level 1
execute if score #nb mt.gate matches 1 run return run function mttide:leg/nb1/f
function mttide:leg/nb0/f
