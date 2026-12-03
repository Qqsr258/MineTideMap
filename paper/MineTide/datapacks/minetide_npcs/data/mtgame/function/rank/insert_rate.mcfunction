$data modify storage mtgame:rank_work build.rate insert $(slot) from storage mtgame:rank_work row
execute if data storage mtgame:rank_work build.rate[5] run data remove storage mtgame:rank_work build.rate[5]
