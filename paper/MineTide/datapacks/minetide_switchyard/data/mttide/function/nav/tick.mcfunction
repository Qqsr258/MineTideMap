execute if score @s mt.stall matches 65 run function mttide:nav/recover
execute if score @s mt.stall matches 145 run function mttide:nav/recover
execute store result score #px mt.vec run data get storage mttide:work runner.Pos[0] 1000
execute store result score #py mt.vec run data get storage mttide:work runner.Pos[1] 1000
execute store result score #pz mt.vec run data get storage mttide:work runner.Pos[2] 1000
function mttide:move/vector
execute if score @s mt.glide matches 1 run return run function mttide:nav/glide_tick
execute if score #dx mt.vec matches -95..95 if score #dz mt.vec matches -95..95 if score #dy mt.vec matches -680..680 run function mttide:nav/reached
execute if entity @s[tag=mt_tide] run function mttide:move/drive
