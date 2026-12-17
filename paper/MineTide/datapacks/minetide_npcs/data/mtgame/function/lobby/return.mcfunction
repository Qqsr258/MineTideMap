tag @s remove mtg.watching_round
execute at @s run function mtgame:marker/release
tag @s remove mtg.play
tag @s remove mtg.watch
team join mt_neutral @s
gamemode adventure @s
execute in minecraft:overworld run tp @s 40.5 140 24.5 180 0
function mtgame:vitals/restore
execute in minecraft:overworld run spawnpoint @s 40 140 24 180
scoreboard players operation @s mtg.round = #round mtg.match
scoreboard players set @s mtg.confirm 0
scoreboard players set @s mtg.pad 0
