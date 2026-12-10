execute unless function mtgate:work/eligible run return 0
execute if score @s mtn.recall matches 1.. run return 0
execute if score #e1 mtg.beat = #clock mtg.sys run return 0
execute unless loaded 85 78 93 run return 0
execute unless loaded 88 81 93 run return 0
execute unless function mtgate:tool/spend run return 0
return run function mtgate:shaft/e1/flip
