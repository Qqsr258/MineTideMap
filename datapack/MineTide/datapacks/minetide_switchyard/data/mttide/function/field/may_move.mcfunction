execute store result score #px mt.vec run data get storage mttide:field_work sourcepos[0] 1000
execute store result score #py mt.vec run data get storage mttide:field_work sourcepos[1] 1000
execute store result score #pz mt.vec run data get storage mttide:field_work sourcepos[2] 1000
scoreboard players set #refresh mt.field 0
execute unless score @s mt.fmask = #mask mt.field run scoreboard players set #refresh mt.field 1
scoreboard players operation #travel mt.field = #px mt.vec
scoreboard players operation #travel mt.field -= @s mt.fmx
execute unless score #travel mt.field matches -119..119 run scoreboard players set #refresh mt.field 1
scoreboard players operation #travel mt.field = #py mt.vec
scoreboard players operation #travel mt.field -= @s mt.fmy
execute unless score #travel mt.field matches -119..119 run scoreboard players set #refresh mt.field 1
scoreboard players operation #travel mt.field = #pz mt.vec
scoreboard players operation #travel mt.field -= @s mt.fmz
execute unless score #travel mt.field matches -119..119 run scoreboard players set #refresh mt.field 1
execute if score @s mt.wait matches 1.. if score @s mt.ftrial matches 0..4 run function mttide:field/check_trial
execute if score #refresh mt.field matches 1 run function mttide:field/checkpoint
return run function mttide:field/try_direction with storage mttide:field_work way
