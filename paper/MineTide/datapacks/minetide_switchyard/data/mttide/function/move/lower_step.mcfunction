execute if score #dx mt.vec matches -170..170 if score #dz mt.vec matches -170..170 if score #dy mt.vec matches -650..650 run function mttide:move/reached
execute if entity @s[tag=mt_tide] run function mttide:move/drive
