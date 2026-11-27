scoreboard players set #tagged mt.field 1
function mttide:field/locate
scoreboard players operation #dest mt.field = #found mt.field
execute if score #dest mt.field matches ..-1 run return 0
execute store result score #rise mt.field run data get storage mttide:field_work pos[1] 1000
scoreboard players operation #ground_y mt.field = #floor mt.field
scoreboard players operation #ground_y mt.field *= #1000 mt.field
scoreboard players operation #rise mt.field -= #ground_y mt.field
execute if score #rise mt.field matches 1401.. run return run scoreboard players set #dest mt.field -1
execute store result score #gx mt.field run data get storage mttide:field_work loc.x 1
execute store result score #gz mt.field run data get storage mttide:field_work loc.z 1
scoreboard players operation #gy mt.field = #floor mt.field
data modify storage mttide:field_work goalpos set from storage mttide:field_work pos
