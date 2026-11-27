$execute if data storage mtgame:lobby_markers p$(id).item run function mtgame:marker/restore_item with storage mtgame:marker args
$execute if data storage mtgame:lobby_markers p$(id).item unless score #restored mtg.match matches 1 run return 0
$data remove storage mtgame:lobby_markers p$(id)
tag @s remove mtg.lobby_marker
