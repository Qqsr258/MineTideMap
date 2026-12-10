$execute unless data storage mttide:shaft_escape grid.p$(x)_$(z).y$(y) run return run function mttide:shaft/escape_missing
$data modify storage mttide:shaft point set from storage mttide:shaft_escape grid.p$(x)_$(z).y$(y)
function mttide:shaft/set_point with storage mttide:shaft point
scoreboard players set @s mt.esc 1
