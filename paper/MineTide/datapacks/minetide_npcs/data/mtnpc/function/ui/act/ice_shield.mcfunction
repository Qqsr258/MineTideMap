execute unless score #active mt.maps matches 4 run return 0
execute unless score #phase mtg.match matches 1 run return 0
execute unless function mtnpc:ui/guard_shop run return 0
execute if score #wing mtn.sys matches 1 run return run function mtnpc:shop/north/ice_shield
execute if score #wing mtn.sys matches 2 run return run function mtnpc:shop/east/ice_shield
