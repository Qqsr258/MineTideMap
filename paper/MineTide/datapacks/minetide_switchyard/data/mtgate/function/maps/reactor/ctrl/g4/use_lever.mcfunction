execute unless function mtgate:work/eligible run return 0
execute if score @s mtn.recall matches 1.. run return 0
execute if score #reactor_g4 mtg.beat = #clock mtg.sys run return 0
execute unless loaded 53 73 49 run return 0
execute unless loaded 57 73 54 run return 0
execute unless function mtgate:tool/spend run return 0
return run function mtgate:maps/reactor/ctrl/g4/flip
