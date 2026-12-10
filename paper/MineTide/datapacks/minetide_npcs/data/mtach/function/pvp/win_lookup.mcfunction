$execute store success score #indexed mtg.rank run data get storage mtgame:rank ids."$(a)_$(b)_$(c)_$(d)"
$execute if score #indexed mtg.rank matches 1 run data modify storage mtach:pvp index.i set from storage mtgame:rank ids."$(a)_$(b)_$(c)_$(d)"
execute if score #indexed mtg.rank matches 1 run return run function mtach:pvp/win_record with storage mtach:pvp index
# Fall back to the UUID on older records that have no index entry.
$execute store result score #saved_wins mtg.rank run data get storage mtgame:rank records[{uuid:[I;$(a),$(b),$(c),$(d)]}].wins
function mtach:pvp/win_awards
