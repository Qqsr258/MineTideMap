execute store result storage mtgame:rank_work cursor.i int 1 run scoreboard players get #cursor mtg.rank
function mtgame:rank/read with storage mtgame:rank_work cursor
scoreboard players add #cursor mtg.rank 1
