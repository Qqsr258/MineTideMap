execute unless function mtgate:work/eligible run return 0
execute if score @s mtn.recall matches 1.. run return 0
execute if score #reactor_g3 mtg.beat = #clock mtg.sys run return 0
execute unless loaded 97 75 100 run return 0
execute unless loaded 100 78 100 run return 0
execute unless function mtgate:tool/spend run return 0
return run function mtgate:maps/reactor/ctrl/g3/flip
