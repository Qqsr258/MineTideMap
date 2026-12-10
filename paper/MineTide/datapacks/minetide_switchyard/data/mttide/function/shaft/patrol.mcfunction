execute if score #knock mt.ai matches 1 run return 0
scoreboard players set @s mt.mode 0
execute unless score @s mt.track matches 0..3 run function mttide:shaft/start
scoreboard players set #closed mt.vec 0
execute if score @s mt.sgate matches 1.. run function mttide:shaft/check_gate
execute if score #closed mt.vec matches 1 run return run function mttide:shaft/blocked
scoreboard players set @s mt.blocked 0
scoreboard players add @s mt.stall 1
scoreboard players operation @s mt.x = @s mt.sx
scoreboard players operation @s mt.y = @s mt.sy
scoreboard players operation @s mt.z = @s mt.sz
execute store result score #px mt.vec run data get storage mttide:work runner.Pos[0] 1000
execute store result score #py mt.vec run data get storage mttide:work runner.Pos[1] 1000
execute store result score #pz mt.vec run data get storage mttide:work runner.Pos[2] 1000
function mttide:move/vector
execute if score #dx mt.vec matches -240..240 if score #dz mt.vec matches -240..240 if score #dy mt.vec matches -680..680 run return run function mttide:shaft/advance
execute if score @s mt.track matches 3 unless score @s mt.esc matches 1 run return run function mttide:shaft/recover
execute if score @s mt.stall matches 28.. run return run function mttide:shaft/recover
execute unless score #dx mt.vec matches -1900..1900 run return run function mttide:shaft/recover
execute unless score #dz mt.vec matches -1900..1900 run return run function mttide:shaft/recover
execute unless score #dy mt.vec matches -1550..1550 run return run function mttide:shaft/recover
function mttide:move/drive
