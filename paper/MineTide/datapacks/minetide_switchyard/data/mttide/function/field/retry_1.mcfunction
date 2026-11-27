scoreboard players set @s mt.fturn 2
scoreboard players set @s mt.ftrial 1
execute store result score #dx mt.vec run data get storage mttide:field_work pending.d1.x 1000
scoreboard players add #dx mt.vec 500
execute if data storage mttide:field_work pending.d1.smooth store result score #dx mt.vec run data get storage mttide:field_work pending.d1.ax 1000
execute store result score @s mt.frx run data get storage mttide:field_work sourcepos[0] 1000
scoreboard players operation #dx mt.vec -= @s mt.frx
execute store result score #dz mt.vec run data get storage mttide:field_work pending.d1.z 1000
scoreboard players add #dz mt.vec 500
execute if data storage mttide:field_work pending.d1.smooth store result score #dz mt.vec run data get storage mttide:field_work pending.d1.az 1000
execute store result score @s mt.frz run data get storage mttide:field_work sourcepos[2] 1000
scoreboard players operation #dz mt.vec -= @s mt.frz
execute if data storage mttide:field_work pending.d1.smooth run return run function mttide:field/flat_motion
function mttide:move/drive
return 0
