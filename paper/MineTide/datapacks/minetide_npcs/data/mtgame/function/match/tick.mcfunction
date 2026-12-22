execute if score #phase mtg.match matches 1 run function mtgame:ore/collect
execute if score #rebuild mtg.rank matches 1 run function mtgame:rank/batch
execute as @a[tag=mtg.kitted] at @s unless score @s mtg.round = #round mtg.match run function mtgame:kit/leave
execute if score #phase mtg.match matches 0 as @a[tag=mtg.kitted] at @s run function mtgame:kit/leave
execute if score #phase mtg.match matches 1 as @a[tag=mtg.kitted] at @s run function mtgame:marker/check
execute if score #phase mtg.match matches 1 as @a[tag=mtg.play,tag=!mtg.kitted] unless score @s mtg.round = #round mtg.match run function mtgame:lobby/return
execute as @a[tag=mtg.watch,tag=mtg.watching_round,gamemode=spectator] at @s unless score @s mtg.round = #round mtg.match run function mtgame:match/return_watcher
function mtgame:lobby/tick
execute if score #phase mtg.match matches 0 as @a[tag=mtg.member,tag=mtg.play,tag=!mtg.watch,tag=!mtg.kitted,tag=!mtg.lobby_marker] at @s run function mtgame:marker/select
execute as @a[tag=mtg.lobby_marker] at @s run function mtgame:marker/lobby_tick
execute if score #phase mtg.match matches 1 run function mtgame:match/active
execute if score #phase mtg.match matches 1 run function mtgame:sidebar/tick
execute unless score #phase mtg.match matches 1 if score #show mtg.side matches 1 run function mtgame:sidebar/hide
execute if score #phase mtg.match matches 3 if score #op mtg.match matches 2 run function mtgame:match/result_tick
execute if score #phase mtg.match matches 2 run function mtgame:match/result_tick
execute if score #phase mtg.match matches 2 run function mtgame:arena/work
execute if score #phase mtg.match matches 3 if score #op mtg.match matches 1 if score #departed mtg.match matches 1 run function mtgame:match/countdown
execute if score #phase mtg.match matches 3 run function mtgame:arena/work
