execute unless function mttide:field/sweep run return 0
data modify storage mttide:field_work way.smooth set value 1b
execute unless function mttide:field/may_move run return run function mttide:field/smooth_denied
scoreboard players operation @s mt.x = #aimx mt.field
scoreboard players operation @s mt.z = #aimz mt.field
scoreboard players operation @s mt.y = #gy100 mt.field
scoreboard players operation @s mt.y *= #10 mt.field
$execute facing $(ax) $(y) $(az) run rotate @s ~ 0
function mttide:field/write_motion
scoreboard players set #route mt.ai 1
return 1
