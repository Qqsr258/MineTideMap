execute if score #phase mtg.match matches 1 unless entity @s[type=minecraft:player,tag=mtg.play] run return 0
execute if score #phase mtg.match matches 1 unless entity @s[team=mt_north] unless entity @s[team=mt_east] run return 0
execute if score #phase mtg.match matches 1 unless score @s mtg.round = #round mtg.match run return 0
execute at @s if predicate mttide:in_team_base run return 0
tag @s add mt_ready
execute unless score @s mt.pid matches 1.. run return run function mttide:pursuit/new_life
execute if score @s mt.deaths > @s mt.life run function mttide:pursuit/new_life
