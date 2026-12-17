execute unless function mtgate:work/eligible run return 0
execute if score @s mtn.recall matches 1.. run return 0
execute if score #cryolab_g2 mtg.beat = #clock mtg.sys run return 0
execute unless loaded 99 71 89 run return 0
execute unless loaded 99 74 92 run return 0
execute unless function mtgate:tool/spend run return 0
return run function mtgate:maps/cryolab/ctrl/g2/flip
