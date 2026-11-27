execute store result storage mttide:work index.leg int 1 run scoreboard players get @s mt.leg
execute store result storage mttide:work index.i int 1 run scoreboard players get @s mt.i
function mttide:move/read with storage mttide:work index
execute if score @s mt.leg matches 10 if score @s mt.i matches 5..16 run function mttide:move/floor/nb0
execute if score @s mt.leg matches 12 if score @s mt.i matches 5..16 run function mttide:move/floor/eb0
execute store result score @s mt.x run data get storage mttide:work cell[0]
execute store result score @s mt.y run data get storage mttide:work cell[1]
execute store result score @s mt.z run data get storage mttide:work cell[2]
execute if score @s mt.dir matches 1 run data modify storage mttide:work aim.yaw set from storage mttide:work cell[3]
execute if score @s mt.dir matches -1 run data modify storage mttide:work aim.yaw set from storage mttide:work cell[4]
function mttide:move/face with storage mttide:work aim
