execute if score #phase mtg.match = #phase mtg.match unless score #phase mtg.match matches 1 run return 0
execute if score #phase mtg.match matches 1 unless entity @s[type=minecraft:player,tag=mtg.play] run return 0
execute if score #phase mtg.match matches 1 unless entity @s[team=mt_north] unless entity @s[team=mt_east] run return 0
execute if score #phase mtg.match matches 1 unless score @s mtg.round = #round mtg.match run return 0
execute if score @s mtn.recall matches 1.. run return 0
execute if score #left mt.roll matches 1.. run return 0
execute unless function mtroller:site/intact run return run function mtgate:feedback/obstructed
execute as @a[scores={mtr.hand=1..}] run function mtroller:hand/cancel
data remove storage mtach:gate roller
scoreboard players set #left mt.roll 112
function mtroller:row/open_78
execute positioned 57.5 80 71.5 run playsound minecraft:block.piston.contract block @a[distance=..16] ~ ~ ~ 0.75 0.8
execute if entity @s[type=minecraft:player] run function mtach:journal/position {x:115,y:160,z:143}
execute if entity @s[type=player] run function mtach:journal/open
return 1
