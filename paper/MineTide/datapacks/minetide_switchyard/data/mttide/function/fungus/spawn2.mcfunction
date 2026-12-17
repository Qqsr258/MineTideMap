execute if score #bow mt.wave matches 1 run function mttide:spawn/archer
execute unless score #bow mt.wave matches 1 run function mttide:spawn/husk
execute as @e[tag=mt_new_runner,distance=..1,limit=1,sort=nearest] run tag @s add mtf.route2
execute as @e[tag=mt_new_runner,distance=..1,limit=1,sort=nearest] run function mttide:spawn/setup
execute as @e[tag=mtf.route2,distance=..0.2,limit=1,sort=nearest] run scoreboard players operation @s mt.squad = #group mt.wave
execute as @e[tag=mtf.route2,distance=..0.2,limit=1,sort=nearest] run scoreboard players add @s mt.squad 11
