execute store result score #lo mt.field run data get storage mttide:field_work edge[7] 1
execute store result score #hi mt.field run data get storage mttide:field_work edge[8] 1
execute store result score #plane mt.field run data get storage mttide:field_work edge[9] 1
execute if score #portal mt.field matches 1 run return run function mttide:field/project_0
execute if score #portal mt.field matches 2 run return run function mttide:field/project_1
execute if score #portal mt.field matches 3 run return run function mttide:field/project_2
execute if score #portal mt.field matches 4 run return run function mttide:field/project_3
