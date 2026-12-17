execute unless function mtgate:work/eligible run return 0
execute if score @s mtn.recall matches 1.. run return 0
execute if score #paire14 mtg.beat = #clock mtg.sys run return 0
execute unless loaded 85 78 93 run return 0
execute unless loaded 88 81 93 run return 0
execute unless score #e1 mt.gate matches 1 if score #e4 mt.gate matches 1 unless loaded 83 78 70 run return 0
execute unless score #e1 mt.gate matches 1 if score #e4 mt.gate matches 1 unless loaded 83 81 73 run return 0
execute unless function mtgate:tool/spend run return 0
return run function mtgate:shaft/e1/flip
