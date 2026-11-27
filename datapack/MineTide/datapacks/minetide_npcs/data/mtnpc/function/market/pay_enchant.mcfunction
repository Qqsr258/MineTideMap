execute unless score #match mtn.sys matches 1 run return 0
execute if score #wing mtn.sys matches 1 if entity @s[team=mt_north] run return run function mtnpc:market/pay_enchant_north
execute if score #wing mtn.sys matches 2 if entity @s[team=mt_east] run return run function mtnpc:market/pay_enchant_east
return 0
