execute if score #dx mt.vec matches -150..150 if score #dz mt.vec matches -150..150 if score #dy mt.vec matches -680..680 run function mttide:nav/reached
execute unless entity @s[tag=mt_tide] run return 0
execute unless score @s mt.glide matches 1 run return run function mttide:move/drive
return run function mttide:nav/glide_drive
