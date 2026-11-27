execute unless score #east mtn.iron matches 5.. run return run function mtnpc:market/short_iron
execute unless score #east mtn.gold matches 3.. run return run function mtnpc:market/short_gold
execute unless score #east mtn.diamond matches 1.. run return run function mtnpc:market/short_diamond
scoreboard players remove #east mtn.iron 5
scoreboard players remove #east mtn.gold 3
scoreboard players remove #east mtn.diamond 1
return 1
