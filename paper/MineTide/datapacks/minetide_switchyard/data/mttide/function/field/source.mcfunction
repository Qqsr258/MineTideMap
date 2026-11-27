execute unless score #src mt.field matches -2 run return 0
data modify storage mttide:field_work pos set from storage mttide:work runner.Pos
function mttide:field/locate_pos
scoreboard players operation #src mt.field = #found mt.field
execute if score #found mt.field matches ..-1 run return 0
scoreboard players operation #splain mt.field = #plain mt.field
scoreboard players operation #sy mt.field = #floor mt.field
execute store result score #sx mt.field run data get storage mttide:field_work loc.x 1
execute store result score #sz mt.field run data get storage mttide:field_work loc.z 1
data modify storage mttide:field_work sourcepos set from storage mttide:field_work pos
scoreboard players set #boxed mt.field 0
execute if score #splain mt.field matches 1 if score #height mt.field matches 0 if block ~1 ~0 ~0 #mttide:field/full_wall if block ~1 ~1 ~0 #mttide:field/full_wall if block ~-1 ~0 ~0 #mttide:field/full_wall if block ~-1 ~1 ~0 #mttide:field/full_wall if block ~0 ~0 ~1 #mttide:field/full_wall if block ~0 ~1 ~1 #mttide:field/full_wall if block ~0 ~0 ~-1 #mttide:field/full_wall if block ~0 ~1 ~-1 #mttide:field/full_wall run function mttide:field/check_box_height
