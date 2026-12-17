scoreboard players remove #returns mt.dseg 1
tag @s remove mt.dual_return
scoreboard players set @s mt.dmiss 0
execute if score @s mt.danchor matches 2 run return run function mttide:shaft/terminal/w
execute if score @s mt.danchor matches 5 run return run function mttide:shaft/terminal/e
function mttide:shaft/dual/migrate
