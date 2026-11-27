scoreboard players set #phase mtg.match 3
scoreboard players set #part mtg.match 0
function mttide:admin/reset
execute unless score #held mtg.match matches 1 run function mtgame:arena/claim
