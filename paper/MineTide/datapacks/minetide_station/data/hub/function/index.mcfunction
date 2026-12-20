$execute unless data storage mtgame:rank ids."$(a)_$(b)_$(c)_$(d)" run return 0
$data modify storage hub:read row.i set from storage mtgame:rank ids."$(a)_$(b)_$(c)_$(d)"
function hub:stats with storage hub:read row
