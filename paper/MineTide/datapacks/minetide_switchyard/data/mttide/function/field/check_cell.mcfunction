data remove storage mttide:field_work way.smooth
execute store result storage mttide:field_work way.x int 1 run scoreboard players get #nx mt.field
execute store result storage mttide:field_work way.y int 1 run scoreboard players get #ny mt.field
execute store result storage mttide:field_work way.z int 1 run scoreboard players get #nz mt.field
execute if score #nx mt.field > #sx mt.field run data modify storage mttide:field_work way.dir set value 0
execute if score #nx mt.field < #sx mt.field run data modify storage mttide:field_work way.dir set value 1
execute if score #nz mt.field > #sz mt.field run data modify storage mttide:field_work way.dir set value 2
execute if score #nz mt.field < #sz mt.field run data modify storage mttide:field_work way.dir set value 3
return run function mttide:field/cell with storage mttide:field_work way
