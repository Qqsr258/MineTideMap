execute unless entity @s[tag=mtg.lobby_marker] run return 1
function mtgame:marker/clear_loose
execute store result storage mtgame:marker args.id int 1 run scoreboard players get @s mtn.id
function mtgame:marker/restore_reserved with storage mtgame:marker args
