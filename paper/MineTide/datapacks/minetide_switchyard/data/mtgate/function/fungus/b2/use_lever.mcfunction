execute unless function mtgate:work/eligible run return 0
execute if score @s mtn.recall matches 1.. run return 0
execute if score #fb2n2 mtg.beat = #clock mtg.sys run return 0
execute unless function mtgate:tool/spend run return 0
return run function mtgate:fungus/b2/flip
