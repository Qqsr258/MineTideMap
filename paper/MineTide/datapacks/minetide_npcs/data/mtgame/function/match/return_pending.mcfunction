scoreboard players set #result mtg.match 0
execute as @a[tag=mtg.kitted] at @s run function mtgame:kit/leave
execute as @a[tag=mtg.watch,gamemode=spectator] at @s run function mtgame:match/return_watcher
