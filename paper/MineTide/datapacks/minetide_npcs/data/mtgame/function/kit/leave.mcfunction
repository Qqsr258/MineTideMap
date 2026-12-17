scoreboard players reset @s mtg.guard
function mtgame:match/clear_player
function mtgame:match/empty_inventory
execute store result storage mtgame:kit args.id int 1 run scoreboard players get @s mtn.id
execute if score @s mtn.id matches 1.. run function mtgame:kit/unpack with storage mtgame:kit args
tag @s remove mtg.kitted
tag @s remove mtg.settled
tag @s remove mtg.inventory_v2
tag @s remove mtg.inventory_checked
scoreboard players reset @s mtg.deaths
scoreboard players reset @s mtg.revive
tag @s remove mtg.down
function mtgame:lobby/return
