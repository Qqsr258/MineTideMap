$data modify storage mtgame:rank_work row set from storage mtgame:rank records[$(i)]
execute store result score #wins mtg.rank run data get storage mtgame:rank_work row.wins
execute store result score #games mtg.rank run data get storage mtgame:rank_work row.games
execute store result score #kills mtg.rank run data get storage mtgame:rank_work row.kills
function mtgame:rank/place_wins
function mtgame:rank/place_kills
execute if score #games mtg.rank matches 1.. run function mtgame:rank/place_rate
