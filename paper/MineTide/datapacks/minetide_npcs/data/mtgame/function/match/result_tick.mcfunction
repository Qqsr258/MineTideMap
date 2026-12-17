execute if score #phase mtg.match matches 2 unless score #op mtg.match matches 2 run function mtgame:match/start_reset
execute if score #result mtg.match matches 1.. run scoreboard players remove #result mtg.match 1
execute if score #result mtg.match matches 1.. run gamemode spectator @a[tag=mtg.kitted,gamemode=!spectator]
execute unless score #result mtg.match matches 1.. run function mtgame:match/return_pending
