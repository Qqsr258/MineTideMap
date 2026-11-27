execute store result storage mttide:field_work loc.x int 1 run data get storage mttide:field_work pos[0] 1
execute store result storage mttide:field_work loc.y int 1 run data get storage mttide:field_work pos[1] 1
execute store result storage mttide:field_work loc.z int 1 run data get storage mttide:field_work pos[2] 1
scoreboard players set #found mt.field -1
function mttide:field/find_column with storage mttide:field_work loc
execute if score #found mt.field matches ..-1 run return 0
scoreboard players set #plain mt.field 0
execute if score #found mt.field matches 1000000.. run scoreboard players set #plain mt.field 1
execute if score #plain mt.field matches 1 run scoreboard players remove #found mt.field 1000000
scoreboard players operation #floor mt.field = #found mt.field
scoreboard players operation #floor mt.field %= #128 mt.field
scoreboard players operation #found mt.field /= #128 mt.field
execute store result storage mttide:field_work loc.floor int 1 run scoreboard players get #floor mt.field
execute store result score #height mt.field run data get storage mttide:field_work loc.y 1
scoreboard players operation #height mt.field -= #floor mt.field
execute store result score #valid mt.field run function mttide:field/validate_position with storage mttide:field_work loc
execute unless score #valid mt.field matches 1 run return run scoreboard players set #found mt.field -1
return 1
