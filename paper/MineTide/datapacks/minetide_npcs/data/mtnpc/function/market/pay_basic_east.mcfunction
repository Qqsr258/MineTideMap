execute unless score #east mtn.iron matches 2.. run return run function mtnpc:market/short_iron
execute unless score #east mtn.gold matches 1.. run return run function mtnpc:market/short_gold
scoreboard players remove #east mtn.iron 2
scoreboard players remove #east mtn.gold 1
return 1
