execute unless function mtgate:work/eligible run return 0
execute if score @s mtn.recall matches 1.. run return 0
execute if score #w4 mtg.beat = #clock mtg.sys run return 0
execute unless loaded 44 78 70 run return 0
execute unless loaded 44 81 73 run return 0
execute unless function mtgate:tool/spend run return 0
return run function mtgate:shaft/w4/flip
