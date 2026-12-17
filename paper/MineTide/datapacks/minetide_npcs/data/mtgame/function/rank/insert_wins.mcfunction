$data modify storage mtgame:rank_work build.wins insert $(slot) from storage mtgame:rank_work row
execute if data storage mtgame:rank_work build.wins[15] run data remove storage mtgame:rank_work build.wins[15]
