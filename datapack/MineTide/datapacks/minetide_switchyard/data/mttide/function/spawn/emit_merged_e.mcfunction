execute store result score #archer mt.vec run function mttide:spawn/is_archer
execute if score #archer mt.vec matches 1 store result score #spawned mt.vec run function mttide:spawn/archer
execute unless score #archer mt.vec matches 1 store result score #spawned mt.vec run function mttide:spawn/husk
execute unless score #spawned mt.vec matches 1 run return 0
execute as @e[type=#mttide:runners,tag=mt_new_runner,distance=..0.01,limit=1] at @s run function mttide:spawn/merged_e
