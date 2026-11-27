scoreboard players operation @s mt.fcx = #sx mt.field
scoreboard players operation @s mt.fcy = #sy mt.field
scoreboard players operation @s mt.fcz = #sz mt.field
execute store result score #startx mt.field run data get storage mttide:field_work sourcepos[0] 100
scoreboard players operation #aimx mt.field = #sx mt.field
scoreboard players operation #aimx mt.field *= #100 mt.field
scoreboard players add #aimx mt.field 50
scoreboard players operation #offsetx mt.field = #aimx mt.field
scoreboard players operation #offsetx mt.field -= #startx mt.field
execute store result score #startz mt.field run data get storage mttide:field_work sourcepos[2] 100
scoreboard players operation #aimz mt.field = #sz mt.field
scoreboard players operation #aimz mt.field *= #100 mt.field
scoreboard players add #aimz mt.field 50
scoreboard players operation #offsetz mt.field = #aimz mt.field
scoreboard players operation #offsetz mt.field -= #startz mt.field
execute if score #offsetx mt.field matches -2..2 if score #offsetz mt.field matches -2..2 run scoreboard players set @s mt.falign 2
execute if score @s mt.falign matches 2 run return 0
scoreboard players set @s mt.falign 1
data modify storage mttide:field_work way.test set value "clear_body"
return run function mttide:field/straight_vector
