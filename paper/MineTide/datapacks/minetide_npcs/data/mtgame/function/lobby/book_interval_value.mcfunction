$execute if score #active mt.maps matches 2 run return run function mtgame:maps/shaft/lobby/book_interval_value {value:"$(value)"}
$execute if score #active mt.maps matches 3 run return run function mtgame:maps/reactor/lobby/book_interval_value {value:"$(value)"}
$execute if score #active mt.maps matches 4 run return run function mtgame:maps/cryolab/lobby/book_interval_value {value:"$(value)"}
$execute if score #active mt.maps matches 5 run return run function mtgame:maps/collider/lobby/book_interval_value {value:"$(value)"}
$return run function mtgame:maps/classic/lobby/book_interval_value {value:"$(value)"}
