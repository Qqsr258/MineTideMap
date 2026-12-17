execute if entity @s[tag=mtg.duel] run return 0
execute if entity @s[tag=mtg.lobby_marker] run return run function mtgame:marker/check
execute unless entity @s[team=mt_north] unless entity @s[team=mt_east] run return 0
execute unless score @s mtn.id matches 1.. run function mtnpc:forge/id
execute store result storage mtgame:marker args.id int 1 run scoreboard players get @s mtn.id
function mtgame:marker/reserve with storage mtgame:marker args
