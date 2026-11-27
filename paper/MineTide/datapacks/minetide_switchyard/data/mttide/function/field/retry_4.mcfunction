scoreboard players set @s mt.fturn 0
scoreboard players set @s mt.ftrial 4
execute store result score #dx mt.vec run data get storage mttide:field_work pending.d4[0] 1000
execute store result score @s mt.frx run data get storage mttide:field_work sourcepos[0] 1000
scoreboard players operation #dx mt.vec -= @s mt.frx
execute store result score #dz mt.vec run data get storage mttide:field_work pending.d4[2] 1000
execute store result score @s mt.frz run data get storage mttide:field_work sourcepos[2] 1000
scoreboard players operation #dz mt.vec -= @s mt.frz
function mttide:move/drive
return 0
