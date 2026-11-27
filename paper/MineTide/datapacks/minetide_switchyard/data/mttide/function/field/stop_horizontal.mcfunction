execute store result score #vx mt.field run data get storage mttide:work runner.Motion[0] 100000
execute store result score #vz mt.field run data get storage mttide:work runner.Motion[2] 100000
execute if score #vx mt.field matches 0 if score #vz mt.field matches 0 run return 0
data modify storage mttide:work motion set from storage mttide:work runner.Motion
data modify storage mttide:work motion[0] set value 0d
data modify storage mttide:work motion[2] set value 0d
function mttide:field/apply_motion
