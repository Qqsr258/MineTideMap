execute unless score #active mt.maps matches 3 run return 0
execute unless score #phase mtg.match matches 1 run return 0
execute unless function mtnpc:ui/guard_shop run return 0
execute if score #wing mtn.sys matches 1 run return run function mtnpc:shop/north/fungus_cart
execute if score #wing mtn.sys matches 2 run return run function mtnpc:shop/east/fungus_cart
