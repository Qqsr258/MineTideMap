execute unless score #north mtn.iron matches 5.. run return run function mtnpc:market/short_iron
execute unless score #north mtn.gold matches 3.. run return run function mtnpc:market/short_gold
execute unless score #north mtn.diamond matches 1.. run return run function mtnpc:market/short_diamond
scoreboard players remove #north mtn.iron 5
scoreboard players remove #north mtn.gold 3
scoreboard players remove #north mtn.diamond 1
return 1
