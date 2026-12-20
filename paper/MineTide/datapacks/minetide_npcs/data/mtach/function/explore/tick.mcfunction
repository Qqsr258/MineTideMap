# Called at a live formal participant after the match clock increments.
execute if entity @s[tag=mtach.done.lost] run return 0
execute unless entity @s[scores={mtg.deaths=0},tag=!mtg.down,gamemode=!spectator] run return run function mtach:explore/death
execute unless entity @s[team=mt_north] unless entity @s[team=mt_east] run return run function mtach:explore/death
execute unless dimension minecraft:overworld run return run function mtach:explore/death
execute unless score #active mt.maps matches 1..2 run return run function mtach:explore/death
execute unless entity @s[x=0,y=32,z=0,dx=127,dy=79,dz=127] run return run function mtach:explore/death
execute if entity @s[team=mt_north] if predicate mtgame:recovery/north run return run function mtach:explore/death
execute if entity @s[team=mt_east] if predicate mtgame:recovery/east run return run function mtach:explore/death
# Missing a live match tick (for example on disconnect) starts a fresh interval.
execute unless score @s mta.away_next = #elapsed mtg.match run scoreboard players set @s mta.away 0
scoreboard players operation @s mta.away_next = #elapsed mtg.match
scoreboard players add @s mta.away_next 1
scoreboard players add @s mta.away 1
scoreboard players operation @s mt.best_away > @s mta.away
execute if score @s mta.away matches 8000 run tag @s add mtach.earn.lost
