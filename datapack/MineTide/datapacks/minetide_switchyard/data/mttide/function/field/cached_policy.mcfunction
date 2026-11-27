$execute if data storage mttide:squads field.g$(squad).m$(mask).d$(dest).s$(src) run return run function mttide:field/use_policy with storage mttide:squads field.g$(squad).m$(mask).d$(dest).s$(src)
function mttide:field/read_policy
$execute store result storage mttide:squads field.g$(squad).m$(mask).d$(dest).s$(src).flat int 1 run scoreboard players get #flat mt.field
$execute store result storage mttide:squads field.g$(squad).m$(mask).d$(dest).s$(src).choice int 1 run scoreboard players get #choice mt.field
