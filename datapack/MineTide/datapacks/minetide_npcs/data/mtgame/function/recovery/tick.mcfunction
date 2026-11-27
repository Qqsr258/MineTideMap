scoreboard players operation #home_prev mtg.match = #elapsed mtg.match
scoreboard players remove #home_prev mtg.match 1
execute as @a[tag=mtg.member,tag=mtg.play,tag=mtg.kitted,tag=!mtg.down,gamemode=!spectator,scores={mtg.deaths=0},team=mt_north] at @s if predicate mtgame:recovery/north run function mtgame:recovery/stay
execute as @a[tag=mtg.member,tag=mtg.play,tag=mtg.kitted,tag=!mtg.down,gamemode=!spectator,scores={mtg.deaths=0},team=mt_east] at @s if predicate mtgame:recovery/east run function mtgame:recovery/stay
