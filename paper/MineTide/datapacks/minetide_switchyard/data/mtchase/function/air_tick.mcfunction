scoreboard players remove @e[tag=mt.dual_air,scores={mt.bounce=1..}] mt.bounce 1
execute as @e[tag=mt.dual_air,scores={mt.bounce=..0},nbt={OnGround:1b}] at @s run function mtchase:land
execute unless entity @e[tag=mt.dual_air,limit=1] run scoreboard players set #air mt.chase 0
