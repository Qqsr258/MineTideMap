data modify storage mttide:work motion set from storage mttide:work runner.Motion
execute store result storage mttide:work motion[0] double 0.001 run scoreboard players get #dx mt.vec
execute store result storage mttide:work motion[2] double 0.001 run scoreboard players get #dz mt.vec
function mttide:field/apply_motion
