execute unless function mtgate:work/eligible run return 0
execute if score @s mtn.recall matches 1.. run return 0
execute if score #cryolab_g0 mtg.beat = #clock mtg.sys run return 0
execute unless loaded 28 71 35 run return 0
execute unless loaded 28 74 38 run return 0
execute unless function mtgate:tool/spend run return 0
return run function mtgate:maps/cryolab/ctrl/g0/flip
