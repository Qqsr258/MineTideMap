scoreboard objectives add mtg.rank dummy
scoreboard objectives add mtg.rside dummy
execute unless data storage mtgame:rank records run data modify storage mtgame:rank records set value []
execute unless data storage mtgame:rank ids run data modify storage mtgame:rank ids set value {}
scoreboard players add #generation mtg.rank 0
scoreboard players set #hundred mtg.rank 100
execute unless score #capacity mtg.rank matches 15 run function mtgame:rank/rebuild
scoreboard players set #capacity mtg.rank 15
function mtgame:rank/render
