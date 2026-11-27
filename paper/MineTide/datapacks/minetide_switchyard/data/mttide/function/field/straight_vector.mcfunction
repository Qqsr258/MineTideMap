scoreboard players operation #deltax mt.field = #aimx mt.field
scoreboard players operation #deltax mt.field -= #startx mt.field
scoreboard players operation #magx mt.field = #deltax mt.field
execute if score #magx mt.field matches ..-1 run scoreboard players operation #magx mt.field *= #neg mt.vec
scoreboard players operation #aimx mt.field *= #10 mt.field
scoreboard players add #aimx mt.field 1
execute store result storage mttide:field_work way.ax double 0.001 run scoreboard players get #aimx mt.field
scoreboard players operation #deltaz mt.field = #aimz mt.field
scoreboard players operation #deltaz mt.field -= #startz mt.field
scoreboard players operation #magz mt.field = #deltaz mt.field
execute if score #magz mt.field matches ..-1 run scoreboard players operation #magz mt.field *= #neg mt.vec
scoreboard players operation #aimz mt.field *= #10 mt.field
scoreboard players add #aimz mt.field 1
execute store result storage mttide:field_work way.az double 0.001 run scoreboard players get #aimz mt.field
execute if score #magx mt.field matches 0 if score #magz mt.field matches 0 run return 0
execute if score #magx mt.field >= #magz mt.field if score #deltax mt.field matches 1.. run data modify storage mttide:field_work way.dir set value 0
execute if score #magx mt.field >= #magz mt.field if score #deltax mt.field matches ..-1 run data modify storage mttide:field_work way.dir set value 1
execute if score #magz mt.field > #magx mt.field if score #deltaz mt.field matches 1.. run data modify storage mttide:field_work way.dir set value 2
execute if score #magz mt.field > #magx mt.field if score #deltaz mt.field matches ..-1 run data modify storage mttide:field_work way.dir set value 3
execute store result storage mttide:field_work way.y int 1 run scoreboard players get #sy mt.field
return run function mttide:field/straight_move with storage mttide:field_work way
