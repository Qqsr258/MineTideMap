scoreboard players operation #nx mt.field = #sx mt.field
scoreboard players operation #nz mt.field = #sz mt.field
execute if score #tz mt.field > #sz mt.field run scoreboard players add #nz mt.field 1
execute if score #tz mt.field < #sz mt.field run scoreboard players remove #nz mt.field 1
return run function mttide:field/check_cell
