$execute if data storage mtgame:rank ids."$(a)_$(b)_$(c)_$(d)" run return run data modify storage mtgame:rank_work index.i set from storage mtgame:rank ids."$(a)_$(b)_$(c)_$(d)"
execute store result storage mtgame:rank_work index.i int 1 run data get storage mtgame:rank records
$data modify storage mtgame:rank ids."$(a)_$(b)_$(c)_$(d)" set from storage mtgame:rank_work index.i
data modify storage mtgame:rank records append value {games:0,wins:0,kills:0}
data modify storage mtgame:rank records[-1].uuid set from storage mtgame:rank_work entry.uuid
