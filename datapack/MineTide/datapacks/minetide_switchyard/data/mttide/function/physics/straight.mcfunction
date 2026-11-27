data modify storage mttide:field_work sourcepos set from storage mttide:work runner.Pos
data modify storage mttide:field_work way set from storage mttide:work runner.chase
execute unless function mttide:field/may_move run return 0
$scoreboard players set @s mt.x $(x)
$scoreboard players set @s mt.y $(y)
scoreboard players operation @s mt.y *= #1000 mt.field
$scoreboard players set @s mt.z $(z)
$execute facing $(ax) $(y) $(az) run rotate @s ~ 0
data modify storage mttide:work motion set from storage mttide:work runner.chase.motion
function mttide:physics/queue with storage mttide:work body
scoreboard players set #route mt.ai 1
return 1
