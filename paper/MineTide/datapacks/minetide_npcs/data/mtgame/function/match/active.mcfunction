scoreboard players add #elapsed mtg.match 1
function mtgame:ore/tick
execute if score #elapsed mtg.match >= #clock_next mtg.match run function mtgame:clock/update
execute as @a[tag=mtg.kitted] run function mtgame:kit/team_coat
execute as @a[tag=mtg.kitted,tag=!mtg.inventory_v2] if score @s mtg.round = #round mtg.match run function mtgame:kit/protect_inventory
execute as @a[tag=mtg.kitted,scores={mtg.deaths=1..}] unless score @s mtg.revive matches 0.. run function mtgame:death/start
execute as @a[tag=mtg.kitted,scores={mtg.deaths=1..}] at @s unless entity @s[nbt={Health:0.0f}] run function mtgame:death/settle
execute as @a[tag=mtg.kitted,tag=mtg.down] at @s run function mtgame:death/wait
function mtnpc:bank/tick
execute unless score #phase mtg.match matches 1 run return 0
function mtgame:recovery/tick
function mtgame:burden/tick
function mtgame:match/check_goal
execute if score #phase mtg.match matches 1 if score #deadline mtg.match matches 1.. if score #elapsed mtg.match >= #deadline mtg.match run function mtgame:match/timeout
