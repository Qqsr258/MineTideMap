execute unless score #installed mt.roll matches 1 run return 0
execute unless function mtgate:work/eligible run return 0
execute if score @s mtn.recall matches 1.. run return 0
execute unless function mtroller:site/intact run return 0
execute if score #left mt.roll matches 7.. run return run function mtnpc:wind/roller_close
scoreboard players set #left mt.roll 0
return run function mtroller:open
