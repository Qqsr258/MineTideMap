$execute if score #active mt.maps matches 4 run return run function mtnpc:maps/reactor/screen/radar/east {dir:"$(dir)",id:"$(id)",u:"$(u)",y:"$(y)"}
$execute if score #active mt.maps matches 5 run return run function mtnpc:maps/cryolab/screen/radar/east {dir:"$(dir)",id:"$(id)",u:"$(u)",y:"$(y)"}
$execute if score #active mt.maps matches 6 run return run function mtnpc:maps/collider/screen/radar/east {dir:"$(dir)",id:"$(id)",u:"$(u)",y:"$(y)"}
$execute if score #active mt.maps matches 2 run return run function mtnpc:maps/shaft/screen/radar/east {dir:"$(dir)",id:"$(id)",u:"$(u)",y:"$(y)"}
$return run function mtnpc:maps/classic/screen/radar/east {dir:"$(dir)",id:"$(id)",u:"$(u)",y:"$(y)"}
