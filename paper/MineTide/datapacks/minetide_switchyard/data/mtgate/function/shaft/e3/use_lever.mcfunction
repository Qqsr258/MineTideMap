execute unless function mtgate:work/eligible run return 0
execute if score @s mtn.recall matches 1.. run return 0
execute if score #pair3 mtg.beat = #clock mtg.sys run return 0
execute unless loaded 71 78 82 run return 0
execute unless loaded 71 81 85 run return 0
execute unless score #e3 mt.gate matches 1 if score #w3 mt.gate matches 1 unless loaded 56 78 82 run return 0
execute unless score #e3 mt.gate matches 1 if score #w3 mt.gate matches 1 unless loaded 56 81 85 run return 0
execute unless function mtgate:tool/spend run return 0
return run function mtgate:shaft/e3/flip
