execute unless function mtgate:work/eligible run return 0
execute if score @s mtn.recall matches 1.. run return 0
execute if score #pair2 mtg.beat = #clock mtg.sys run return 0
execute unless loaded 54 78 100 run return 0
execute unless loaded 54 81 103 run return 0
execute unless score #w2 mt.gate matches 1 if score #e2 mt.gate matches 1 unless loaded 73 78 100 run return 0
execute unless score #w2 mt.gate matches 1 if score #e2 mt.gate matches 1 unless loaded 73 81 103 run return 0
execute unless function mtgate:tool/spend run return 0
return run function mtgate:shaft/w2/flip
