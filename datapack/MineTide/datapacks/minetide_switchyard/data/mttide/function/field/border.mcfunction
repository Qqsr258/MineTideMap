execute store result storage mttide:field_work q.choice int 1 run scoreboard players get #choice mt.field
function mttide:field/exit_data with storage mttide:field_work q
execute store result score #tx mt.field run data get storage mttide:field_work edge[0] 1
execute store result score #tz mt.field run data get storage mttide:field_work edge[2] 1
execute store result score #portal mt.field run data get storage mttide:field_work edge[6] 1
