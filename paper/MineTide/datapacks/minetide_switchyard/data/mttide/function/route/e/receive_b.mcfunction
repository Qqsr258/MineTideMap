scoreboard players set @s mt.phase 5
execute if score @s mt.recv matches 1 run return run function mttide:leg/nb1/r
execute if score @s mt.leg matches 14 run return run function mttide:leg/nb0/legacy_r
execute if score @s mt.leg matches 12 if score @s mt.len matches 49 run return run function mttide:leg/nb0/legacy_r
function mttide:leg/nb0/r
