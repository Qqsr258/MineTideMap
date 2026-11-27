execute if entity @s[tag=mt_navigating] run return run function mttide:nav/tick
execute store result score #px mt.vec run data get storage mttide:work runner.Pos[0] 1000
execute store result score #py mt.vec run data get storage mttide:work runner.Pos[1] 1000
execute store result score #pz mt.vec run data get storage mttide:work runner.Pos[2] 1000
function mttide:move/vector
execute if score @s mt.leg matches 15..17 if score @s mt.y matches 70000 run return run function mttide:move/lower_step
execute if score #dx mt.vec matches -65..65 if score #dz mt.vec matches -65..65 if score #dy mt.vec matches -650..650 run function mttide:move/reached
execute if entity @s[tag=mt_tide] run function mttide:move/drive
