execute unless score @s mtn.price matches 1.. run return 0
execute unless score #north mtn.diamond >= @s mtn.price run return run function mtnpc:market/short_diamond
scoreboard players operation #north mtn.diamond -= @s mtn.price
return 1
