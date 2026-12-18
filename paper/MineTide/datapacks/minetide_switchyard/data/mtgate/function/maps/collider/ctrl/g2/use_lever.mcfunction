execute unless function mtgate:work/eligible run return 0
execute if score @s mtn.recall matches 1.. run return 0
execute if score #collider_g2 mtg.beat = #clock mtg.sys run return 0
execute unless loaded 85 69 95 run return 0
execute unless loaded 88 72 95 run return 0
execute unless function mtgate:tool/spend run return 0
return run function mtgate:maps/collider/ctrl/g2/flip
