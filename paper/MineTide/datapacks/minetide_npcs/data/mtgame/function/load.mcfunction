scoreboard objectives add mtg.match dummy
scoreboard objectives add mtg.round dummy
scoreboard objectives add mtg.tickets dummy
function mtgame:sidebar/load

scoreboard objectives add mtg.deaths deathCount
scoreboard objectives add mtg.guard dummy
scoreboard objectives add mtg.revive dummy
scoreboard players set #two mtg.match 2
bossbar add mtgame:clock {"text":""}
bossbar set mtgame:clock color green
scoreboard players set #ticks_per_sec mtg.match 20
scoreboard players set #secs_per_min mtg.match 60
execute if score #phase mtg.match matches 1 run function mtgame:clock/start
execute unless score #phase mtg.match matches 1 run function mtgame:clock/hide
execute if score #phase mtg.match matches 1 run function mtgame:death/enable
execute unless score #phase mtg.match matches 0..3 run function mtgame:match/init
team modify mt_north friendlyFire false
team modify mt_east friendlyFire false
function mtgame:ore/load
function mtgame:burden/load
function mtgame:recovery/load
function mtgame:rank/load
function mtgame:lobby/load
execute if score #phase mtg.match matches 1..3 run function mtengine:recover
