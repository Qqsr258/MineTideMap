execute unless function mtgate:work/eligible run return 0
execute if score @s mtn.recall matches 1.. run return 0
execute if score #collider_g3 mtg.beat = #clock mtg.sys run return 0
execute unless loaded 39 69 95 run return 0
execute unless loaded 42 72 95 run return 0
execute unless function mtgate:tool/spend run return 0
return run function mtgate:maps/collider/ctrl/g3/flip
