execute store result score #grounded mt.field run data get storage mttide:field_work sourcepos[1] 100
scoreboard players operation #gy100 mt.field = #sy mt.field
scoreboard players operation #gy100 mt.field *= #100 mt.field
scoreboard players operation #grounded mt.field -= #gy100 mt.field
execute unless score #grounded mt.field matches -1..3 run return 0
execute if score @s mt.falign matches 1.. run function mttide:field/check_alignment
execute if score @s mt.falign matches 1 if function mttide:field/recenter run return 1
execute if score #smooth_denied mt.field matches 1 run return 0
data modify storage mttide:field_work way.test set value "surface"
execute if score #choice mt.field matches 0.. if score #portal mt.field matches 0 if score #sx mt.field = #tx mt.field if score #sz mt.field = #tz mt.field run return 0
execute store result score #startx mt.field run data get storage mttide:field_work sourcepos[0] 100
execute store result score #aimx mt.field run data get storage mttide:field_work goalpos[0] 100
execute store result score #startz mt.field run data get storage mttide:field_work sourcepos[2] 100
execute store result score #aimz mt.field run data get storage mttide:field_work goalpos[2] 100
execute if score #portal mt.field matches 1.. run function mttide:field/project
execute if score #choice mt.field matches 0.. if score #portal mt.field matches 0 run function mttide:field/approach_edge
return run function mttide:field/straight_vector
