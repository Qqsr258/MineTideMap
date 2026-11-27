execute store result score #feet_y mt.field run data get storage mttide:field_work sourcepos[1] 1000
scoreboard players operation #floor_y mt.field = #sy mt.field
scoreboard players operation #floor_y mt.field *= #1000 mt.field
scoreboard players operation #feet_y mt.field -= #floor_y mt.field
execute if score #feet_y mt.field matches 0..3 run scoreboard players set #boxed mt.field 1
