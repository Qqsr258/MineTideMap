execute if score #part mtg.match matches 144.. run return run function mtgame:arena/finish
execute store result storage mtgame:reset cursor.part int 1 run scoreboard players get #part mtg.match
function mtgame:arena/dispatch with storage mtgame:reset cursor
scoreboard players add #part mtg.match 1
scoreboard players remove #budget mtg.match 1
execute if score #budget mtg.match matches 1.. if score #changed mtg.match matches ..4095 run function mtgame:arena/next
