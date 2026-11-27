execute store result score #nx mt.field run data get storage mttide:field_work edge[3] 1
execute store result score #ny mt.field run data get storage mttide:field_work edge[4] 1
execute store result score #nz mt.field run data get storage mttide:field_work edge[5] 1
execute if score #near mt.field matches 1 if score #nx mt.field = #gx mt.field if score #ny mt.field = #gy mt.field if score #nz mt.field = #gz mt.field run return run function mttide:field/arrived
return run function mttide:field/check_cell
