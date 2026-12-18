execute unless function mtgate:work/eligible run return 0
execute if score @s mtn.recall matches 1.. run return 0
execute if score #reactor_g0 mtg.beat = #clock mtg.sys run return 0
execute unless loaded 33 74 22 run return 0
execute unless loaded 36 74 25 run return 0
execute unless function mtgate:tool/spend run return 0
return run function mtgate:maps/reactor/ctrl/g0/flip
