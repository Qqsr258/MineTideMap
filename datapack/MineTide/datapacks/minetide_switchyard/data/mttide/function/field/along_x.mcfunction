scoreboard players operation #nx mt.field = #sx mt.field
scoreboard players operation #nz mt.field = #sz mt.field
execute if score #tx mt.field > #sx mt.field run scoreboard players add #nx mt.field 1
execute if score #tx mt.field < #sx mt.field run scoreboard players remove #nx mt.field 1
return run function mttide:field/check_cell
