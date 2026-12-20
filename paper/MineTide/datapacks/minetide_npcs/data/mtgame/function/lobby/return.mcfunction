tag @s remove mtg.unready
tag @s remove mtg.watching_round
execute at @s run function mtgame:marker/release
tag @s remove mtg.play
tag @s remove mtg.watch
team join mt_neutral @s
gamemode adventure @s
execute in minecraft:overworld run tp @s 50.5 140 35.5 180 0
function mtgame:vitals/restore
execute in minecraft:overworld run spawnpoint @s 50 140 35 180
scoreboard players operation @s mtg.round = #round mtg.match
scoreboard players set @s mtg.confirm 0
scoreboard players set @s mtg.pad 0
