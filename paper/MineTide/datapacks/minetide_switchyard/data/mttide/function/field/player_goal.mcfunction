execute if score @s mt.pid = #last_player mt.field run return 1
scoreboard players operation #last_player mt.field = @s mt.pid
function mttide:field/shared_goal
