execute unless score @s mt.squad matches 1..10 run return run function mttide:shaft/dual/migrate
tag @s remove mt.dual_west
tag @s remove mt.dual_east
scoreboard players operation @s mt.from = @s mt.squad
scoreboard players remove @s mt.from 1
scoreboard players operation @s mt.from += #first mt.wave
scoreboard players operation @s mt.from %= #two mt.vec
function mttide:shaft/dual/migrate
