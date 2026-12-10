scoreboard players set #beat mt.chase 0
scoreboard players add #half mt.chase 1
execute if score #half mt.chase matches 2.. run function mtchase:refresh
execute unless score #ready mt.chase matches 1 run return 0
scoreboard players remove @e[type=skeleton,tag=mt_ranged] mt.vec 6
execute as @e[type=skeleton,tag=mt_ranged,scores={mt.vec=..0}] at @s if entity @a[tag=mt_ready,distance=..12,limit=1] run function mttide:archer/tick
execute if score #pursuit mt.chase matches 1 run scoreboard players remove @e[type=husk,tag=mt.dual_chasing,tag=!mt.dual_air,scores={mt.hit=1..}] mt.hit 6
execute if score #pursuit mt.chase matches 1 as @a[tag=mt_ready] run function mtchase:move_group
