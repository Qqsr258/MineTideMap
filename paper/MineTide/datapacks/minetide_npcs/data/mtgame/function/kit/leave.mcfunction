scoreboard players reset @s mtg.guard
function mtgame:burden/clear
execute store result storage mtgame:kit args.id int 1 run scoreboard players get @s mtn.id
function mtgame:kit/unpack with storage mtgame:kit args
