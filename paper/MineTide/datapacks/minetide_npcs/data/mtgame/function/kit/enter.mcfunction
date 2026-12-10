execute at @s run function mtgame:marker/release
execute if entity @s[tag=mtg.lobby_marker] run return 0
execute unless score @s mtn.id matches 1.. run function mtnpc:forge/id
execute store result storage mtgame:kit args.id int 1 run scoreboard players get @s mtn.id
function mtgame:kit/save with storage mtgame:kit args
tag @s add mtg.kitted
tag @s remove mtg.settled
advancement revoke @s only mtgame:equipment_change
tag @s remove mtg.inventory_v2
scoreboard players operation @s mtg.round = #round mtg.match
execute if score #asym_round mtg.match matches 1 if entity @s[team=mt_north] run tag @s add mtg.asym
execute if score #asym_round mtg.match matches 2 if entity @s[team=mt_east] run tag @s add mtg.asym
clear @s
experience set @s 0 levels
experience set @s 0 points
gamemode adventure @s
function mtgame:kit/spawn
function mtgame:kit/starter
