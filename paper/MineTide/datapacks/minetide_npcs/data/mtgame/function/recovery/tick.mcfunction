scoreboard players operation #home_prev mtg.match = #elapsed mtg.match
scoreboard players remove #home_prev mtg.match 1
execute as @a[tag=mtg.member,tag=mtg.play,tag=mtg.kitted,tag=!mtg.watch,tag=!mtg.down,gamemode=!spectator,scores={mtg.deaths=0},team=mt_north] if score @s mtg.round = #round mtg.match at @s if predicate mtgame:recovery/north run function mtgame:recovery/home_north
execute as @a[tag=mtg.member,tag=mtg.play,tag=mtg.kitted,tag=!mtg.watch,tag=!mtg.down,gamemode=!spectator,scores={mtg.deaths=0},team=mt_north] if score @s mtg.round = #round mtg.match at @s if predicate mtgame:recovery/enemy_east run function mtgame:recovery/enemy
execute as @a[tag=mtg.member,tag=mtg.play,tag=mtg.kitted,tag=!mtg.watch,tag=!mtg.down,gamemode=!spectator,scores={mtg.deaths=0},team=mt_east] if score @s mtg.round = #round mtg.match at @s if predicate mtgame:recovery/east run function mtgame:recovery/home_east
execute as @a[tag=mtg.member,tag=mtg.play,tag=mtg.kitted,tag=!mtg.watch,tag=!mtg.down,gamemode=!spectator,scores={mtg.deaths=0},team=mt_east] if score @s mtg.round = #round mtg.match at @s if predicate mtgame:recovery/enemy_north run function mtgame:recovery/enemy
execute as @a[scores={mtg.away=1..}] unless score @s mtg.away_seen = #elapsed mtg.match run function mtgame:recovery/leave_enemy
