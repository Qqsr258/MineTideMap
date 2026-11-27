execute unless score #north mtn.iron matches 2.. run return run function mtnpc:market/short_iron
execute unless score #north mtn.gold matches 1.. run return run function mtnpc:market/short_gold
scoreboard players remove #north mtn.iron 2
scoreboard players remove #north mtn.gold 1
return 1
