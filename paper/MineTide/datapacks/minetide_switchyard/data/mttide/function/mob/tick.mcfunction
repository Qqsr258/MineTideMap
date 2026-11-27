execute unless score @s mt.id = #round mt.wave run return run function mttide:mob/retire
execute unless entity @s[tag=mt_fixed_runner] run function mttide:mob/migrate
execute if entity @s[tag=mt_ranged] run scoreboard players operation @s mt.tier = #tier mt.wave
execute if score #phase mtg.match matches 1 unless score @s mt.tier = #tier mt.wave run function mttide:mob/strength
execute if entity @s[tag=mt_ranged] run function mttide:archer/tick
function mttide:pursuit/tick
