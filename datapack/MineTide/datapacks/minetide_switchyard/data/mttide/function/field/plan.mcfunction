data modify storage mttide:field_work way.test set value "surface"
execute if score #src mt.field = #dest mt.field if score #splain mt.field matches 1 run return run function mttide:field/same_room
function mttide:field/policy
return run function mttide:field/steer
