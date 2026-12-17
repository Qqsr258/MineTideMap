execute unless function mtgate:work/eligible run return 0
execute if score @s mtn.recall matches 1.. run return 0
execute if score #reactor_g5 mtg.beat = #clock mtg.sys run return 0
execute unless loaded 70 73 73 run return 0
execute unless loaded 74 73 78 run return 0
execute unless function mtgate:tool/spend run return 0
return run function mtgate:maps/reactor/ctrl/g5/flip
